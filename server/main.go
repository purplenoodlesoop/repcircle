// RepCircle is a small, single-process, account-free activity leaderboard.
package main

import (
	"context"
	"crypto/rand"
	"crypto/sha256"
	"crypto/subtle"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"log"
	"net"
	"net/http"
	"os"
	"os/signal"
	"path/filepath"
	"sort"
	"strings"
	"sync"
	"syscall"
	"time"
	_ "time/tzdata"
	"unicode"
	"unicode/utf8"

	"connectrpc.com/connect"
	pb "repcircle.local/app/gen/activity/v1"
	"repcircle.local/app/gen/activity/v1/activityv1connect"
)

type operation struct {
	Day      string
	Activity pb.Activity
	Amount   uint32
}
type member struct {
	ID, Name, TokenHash string
	Operations          map[string]operation
}
type group struct {
	ID, Name, Timezone, OwnerID, InviteHash string
	Members                                 map[string]*member
}
type database struct{ Groups map[string]*group }
type service struct {
	mu          sync.Mutex
	db          database
	path        string
	now         func() time.Time
	subscribers map[string]map[chan struct{}]string
	save        func(database) error
}

func randomID(n int) string {
	b := make([]byte, n)
	if _, err := rand.Read(b); err != nil {
		panic(err)
	}
	return hex.EncodeToString(b)
}
func hash(s string) string     { v := sha256.Sum256([]byte(s)); return hex.EncodeToString(v[:]) }
func matches(s, h string) bool { return subtle.ConstantTimeCompare([]byte(hash(s)), []byte(h)) == 1 }
func invalid(s string) error   { return connect.NewError(connect.CodeInvalidArgument, errors.New(s)) }
func unauthorized() error {
	return connect.NewError(connect.CodeUnauthenticated, errors.New("membership unavailable; join again with a current invitation"))
}
func validName(s string) bool {
	return strings.TrimSpace(s) == s && utf8.RuneCountInString(s) >= 1 && utf8.RuneCountInString(s) <= 40 && !strings.ContainsFunc(s, unicode.IsControl)
}
func newService(path string) (*service, error) {
	s := &service{path: path, db: database{Groups: map[string]*group{}}, now: time.Now, subscribers: map[string]map[chan struct{}]string{}}
	if b, err := os.ReadFile(path); err == nil {
		if err = json.Unmarshal(b, &s.db); err != nil {
			return nil, err
		}
		if s.db.Groups == nil {
			return nil, errors.New("invalid database")
		}
	} else if !errors.Is(err, os.ErrNotExist) {
		return nil, err
	}
	s.save = s.persist
	return s, nil
}
func (s *service) persist(db database) error {
	if err := os.MkdirAll(filepath.Dir(s.path), 0700); err != nil {
		return err
	}
	b, err := json.Marshal(db)
	if err != nil {
		return err
	}
	f, err := os.CreateTemp(filepath.Dir(s.path), ".repcircle-*")
	if err != nil {
		return err
	}
	defer os.Remove(f.Name())
	if _, err = f.Write(b); err != nil {
		f.Close()
		return err
	}
	if err = f.Sync(); err != nil {
		f.Close()
		return err
	}
	if err = f.Close(); err != nil {
		return err
	}
	if err = os.Rename(f.Name(), s.path); err != nil {
		return err
	}
	// After rename the transaction is committed. Do not roll it back in memory.
	if d, e := os.Open(filepath.Dir(s.path)); e == nil {
		if e = d.Sync(); e != nil {
			log.Print("warning: database directory sync failed")
		}
		d.Close()
	}
	return nil
}
func clone(db database) database {
	b, _ := json.Marshal(db)
	var out database
	_ = json.Unmarshal(b, &out)
	return out
}
func (s *service) commit(next database, gid string) error {
	if err := s.save(next); err != nil {
		return connect.NewError(connect.CodeInternal, errors.New("could not save; retry with the same operation"))
	}
	s.db = next
	for ch := range s.subscribers[gid] {
		select {
		case ch <- struct{}{}:
		default:
		}
	}
	return nil
}
func (s *service) authenticate(h http.Header) (*group, *member, error) {
	if !strings.HasPrefix(h.Get("Authorization"), "Bearer ") {
		return nil, nil, unauthorized()
	}
	token := strings.TrimPrefix(h.Get("Authorization"), "Bearer ")
	parts := strings.Split(token, ".")
	if len(parts) != 3 {
		return nil, nil, unauthorized()
	}
	g := s.db.Groups[parts[0]]
	if g == nil {
		return nil, nil, unauthorized()
	}
	m := g.Members[parts[1]]
	if m == nil || !matches(token, m.TokenHash) {
		return nil, nil, unauthorized()
	}
	return g, m, nil
}
func (s *service) enroll(g *group, name string) (*pb.Membership, error) {
	if len(g.Members) >= 50 {
		return nil, connect.NewError(connect.CodeResourceExhausted, errors.New("group is full (50 friends)"))
	}
	for _, m := range g.Members {
		if strings.EqualFold(m.Name, name) {
			return nil, connect.NewError(connect.CodeAlreadyExists, errors.New("choose a different nickname"))
		}
	}
	id := randomID(16)
	token := g.ID + "." + id + "." + randomID(32)
	g.Members[id] = &member{ID: id, Name: name, TokenHash: hash(token), Operations: map[string]operation{}}
	return &pb.Membership{GroupId: g.ID, MemberId: id, Token: token}, nil
}
func (s *service) CreateGroup(ctx context.Context, req *connect.Request[pb.CreateGroupRequest]) (*connect.Response[pb.Membership], error) {
	p := req.Msg
	if !validName(p.GroupName) || !validName(p.Nickname) {
		return nil, invalid("names must be 1–40 characters")
	}
	if p.Timezone == "" || len(p.Timezone) > 100 {
		return nil, invalid("choose an IANA timezone")
	}
	if _, err := time.LoadLocation(p.Timezone); err != nil {
		return nil, invalid("unknown IANA timezone")
	}
	s.mu.Lock()
	defer s.mu.Unlock()
	if len(s.db.Groups) >= 100 {
		return nil, connect.NewError(connect.CodeResourceExhausted, errors.New("this server is full"))
	}
	next := clone(s.db)
	g := &group{ID: randomID(16), Name: p.GroupName, Timezone: p.Timezone, Members: map[string]*member{}}
	invite := g.ID + "." + randomID(32)
	g.InviteHash = hash(invite)
	membership, err := s.enroll(g, p.Nickname)
	if err != nil {
		return nil, err
	}
	g.OwnerID = membership.MemberId
	membership.Invite = invite
	next.Groups[g.ID] = g
	if err = s.commit(next, g.ID); err != nil {
		return nil, err
	}
	return connect.NewResponse(membership), nil
}
func (s *service) JoinGroup(ctx context.Context, req *connect.Request[pb.JoinGroupRequest]) (*connect.Response[pb.Membership], error) {
	if !validName(req.Msg.Nickname) {
		return nil, invalid("nickname must be 1–40 characters")
	}
	parts := strings.Split(req.Msg.Invite, ".")
	if len(parts) != 2 {
		return nil, invalid("invitation unavailable")
	}
	s.mu.Lock()
	defer s.mu.Unlock()
	g := s.db.Groups[parts[0]]
	if g == nil || !matches(req.Msg.Invite, g.InviteHash) {
		return nil, connect.NewError(connect.CodeNotFound, errors.New("invitation unavailable"))
	}
	next := clone(s.db)
	membership, err := s.enroll(next.Groups[g.ID], req.Msg.Nickname)
	if err != nil {
		return nil, err
	}
	if err = s.commit(next, g.ID); err != nil {
		return nil, err
	}
	return connect.NewResponse(membership), nil
}
func day(g *group, t time.Time) string {
	loc, _ := time.LoadLocation(g.Timezone)
	return t.In(loc).Format("2006-01-02")
}
func snapshot(g *group, now time.Time) *pb.GroupSnapshot {
	out := &pb.GroupSnapshot{GroupId: g.ID, Name: g.Name, Timezone: g.Timezone, Day: day(g, now), OwnerId: g.OwnerID}
	for _, m := range g.Members {
		r := &pb.Standing{MemberId: m.ID, Nickname: m.Name}
		for _, o := range m.Operations {
			if o.Day != out.Day {
				continue
			}
			switch o.Activity {
			case pb.Activity_ACTIVITY_SQUATS:
				r.Squats += o.Amount
			case pb.Activity_ACTIVITY_PUSHUPS:
				r.Pushups += o.Amount
			case pb.Activity_ACTIVITY_STEPS:
				r.Steps += o.Amount
			}
		}
		out.Standings = append(out.Standings, r)
	}
	sort.Slice(out.Standings, func(i, j int) bool { return out.Standings[i].MemberId < out.Standings[j].MemberId })
	return out
}
func (s *service) AddActivity(ctx context.Context, req *connect.Request[pb.AddActivityRequest]) (*connect.Response[pb.GroupSnapshot], error) {
	p := req.Msg
	if p.Activity < pb.Activity_ACTIVITY_SQUATS || p.Activity > pb.Activity_ACTIVITY_STEPS {
		return nil, invalid("unknown activity")
	}
	limit := uint32(1000)
	if p.Activity == pb.Activity_ACTIVITY_STEPS {
		limit = 100000
	}
	if p.Amount < 1 || p.Amount > limit {
		return nil, invalid("amount outside allowed range")
	}
	if len(p.OperationId) != 32 {
		return nil, invalid("operation ID must be 16 random bytes in hex")
	}
	if _, err := hex.DecodeString(p.OperationId); err != nil {
		return nil, invalid("invalid operation ID")
	}
	s.mu.Lock()
	defer s.mu.Unlock()
	g, m, err := s.authenticate(req.Header())
	if err != nil {
		return nil, err
	}
	if old, ok := m.Operations[p.OperationId]; ok {
		if old.Activity != p.Activity || old.Amount != p.Amount || old.Day != p.Day {
			return nil, connect.NewError(connect.CodeAlreadyExists, errors.New("operation ID reused with different activity"))
		}
		return connect.NewResponse(snapshot(g, s.now())), nil
	}
	now := s.now()
	today := day(g, now)
	if p.Day != today {
		return nil, connect.NewError(connect.CodeFailedPrecondition, errors.New("this entry belongs to a previous day; dismiss it and log today separately"))
	}
	events := 0
	var total uint32
	for _, o := range m.Operations {
		if o.Day == today {
			events++
			if o.Activity == p.Activity {
				total += o.Amount
			}
		}
	}
	if events >= 2000 || total+p.Amount > 1000000 {
		return nil, connect.NewError(connect.CodeResourceExhausted, errors.New("daily activity limit reached"))
	}
	next := clone(s.db)
	nm := next.Groups[g.ID].Members[m.ID]
	loc, _ := time.LoadLocation(g.Timezone)
	cutoff := day(g, now.In(loc).AddDate(0, 0, -7))
	for id, o := range nm.Operations {
		if o.Day < cutoff {
			delete(nm.Operations, id)
		}
	}
	nm.Operations[p.OperationId] = operation{Day: today, Activity: p.Activity, Amount: p.Amount}
	if err = s.commit(next, g.ID); err != nil {
		return nil, err
	}
	return connect.NewResponse(snapshot(next.Groups[g.ID], now)), nil
}
func (s *service) RotateInvite(ctx context.Context, req *connect.Request[pb.RotateInviteRequest]) (*connect.Response[pb.Invite], error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	g, m, err := s.authenticate(req.Header())
	if err != nil {
		return nil, err
	}
	if m.ID != g.OwnerID {
		return nil, connect.NewError(connect.CodePermissionDenied, errors.New("only the group creator can replace its invitation"))
	}
	next := clone(s.db)
	invite := g.ID + "." + randomID(32)
	next.Groups[g.ID].InviteHash = hash(invite)
	if err = s.commit(next, g.ID); err != nil {
		return nil, err
	}
	return connect.NewResponse(&pb.Invite{Invite: invite}), nil
}
func (s *service) WatchGroup(ctx context.Context, req *connect.Request[pb.WatchGroupRequest], stream *connect.ServerStream[pb.GroupSnapshot]) error {
	s.mu.Lock()
	g, m, err := s.authenticate(req.Header())
	if err != nil {
		s.mu.Unlock()
		return err
	}
	gid, mid := g.ID, m.ID
	if s.subscribers[gid] == nil {
		s.subscribers[gid] = map[chan struct{}]string{}
	}
	n := 0
	for _, id := range s.subscribers[gid] {
		if id == mid {
			n++
		}
	}
	if n >= 4 {
		s.mu.Unlock()
		return connect.NewError(connect.CodeResourceExhausted, errors.New("too many open tabs"))
	}
	ch := make(chan struct{}, 1)
	s.subscribers[gid][ch] = mid
	s.mu.Unlock()
	defer func() {
		s.mu.Lock()
		delete(s.subscribers[gid], ch)
		if len(s.subscribers[gid]) == 0 {
			delete(s.subscribers, gid)
		}
		s.mu.Unlock()
	}()
	// Heartbeats also advance the board at group-local midnight, without writes.
	tick := time.NewTicker(25 * time.Second)
	defer tick.Stop()
	for {
		s.mu.Lock()
		out := snapshot(s.db.Groups[gid], s.now())
		s.mu.Unlock()
		if err = stream.Send(out); err != nil {
			return err
		}
		select {
		case <-ctx.Done():
			return ctx.Err()
		case <-ch:
		case <-tick.C:
		}
	}
}

type rateEntry struct {
	started time.Time
	count   int
}

func handler(s *service, webDir string) http.Handler {
	mux := http.NewServeMux()
	path, h := activityv1connect.NewActivityServiceHandler(s, connect.WithReadMaxBytes(64<<10))
	mux.Handle(path, h)
	mux.HandleFunc("/healthz", func(w http.ResponseWriter, r *http.Request) { w.WriteHeader(http.StatusOK); fmt.Fprintln(w, "ok") })
	mux.Handle("/", http.FileServer(http.Dir(webDir)))
	var mu sync.Mutex
	rates := map[string]rateEntry{}
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("X-Content-Type-Options", "nosniff")
		w.Header().Set("Referrer-Policy", "no-referrer")
		w.Header().Set("X-Frame-Options", "DENY")
		w.Header().Set("Cache-Control", "no-store")
		if origin := r.Header.Get("Origin"); origin != "" {
			scheme := "http"
			if r.TLS != nil {
				scheme = "https"
			}
			expected := os.Getenv("PUBLIC_ORIGIN")
			if expected == "" {
				expected = scheme + "://" + r.Host
			}
			if origin != expected {
				http.Error(w, "origin not allowed", http.StatusForbidden)
				return
			}
		}
		if strings.HasSuffix(r.URL.Path, "/CreateGroup") || strings.HasSuffix(r.URL.Path, "/JoinGroup") {
			// Intentionally do not trust X-Forwarded-For. Configure limits at a TLS proxy too.
			ip, _, _ := net.SplitHostPort(r.RemoteAddr)
			now := time.Now()
			mu.Lock()
			for k, v := range rates {
				if now.Sub(v.started) > time.Hour {
					delete(rates, k)
				}
			}
			e, known := rates[ip]
			if !known && len(rates) >= 10000 {
				mu.Unlock()
				http.Error(w, "server busy", http.StatusTooManyRequests)
				return
			}
			if e.started.IsZero() {
				e.started = now
			}
			e.count++
			denied := e.count > 30
			rates[ip] = e
			mu.Unlock()
			if denied {
				http.Error(w, "too many join/create requests; try later", http.StatusTooManyRequests)
				return
			}
		}
		mux.ServeHTTP(w, r)
	})
}
func main() {
	db := os.Getenv("DATA_FILE")
	if db == "" {
		db = "data/state.json"
	}
	s, err := newService(db)
	if err != nil {
		log.Fatal(err)
	}
	web := os.Getenv("WEB_DIR")
	if web == "" {
		web = "../client/build/web"
	}
	addr := os.Getenv("LISTEN_ADDR")
	if addr == "" {
		addr = "127.0.0.1:8080"
	}
	server := &http.Server{Addr: addr, Handler: handler(s, web), ReadHeaderTimeout: 5 * time.Second, IdleTimeout: 60 * time.Second, MaxHeaderBytes: 16 << 10}
	ctx, stop := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer stop()
	go func() {
		<-ctx.Done()
		shutdown, cancel := context.WithTimeout(context.Background(), 5*time.Second)
		defer cancel()
		server.Shutdown(shutdown)
	}()
	log.Printf("RepCircle listening at %s", addr)
	if err = server.ListenAndServe(); err != nil && !errors.Is(err, http.ErrServerClosed) {
		log.Fatal(err)
	}
}
