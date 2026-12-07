package main

import (
	"connectrpc.com/connect"
	"context"
	"errors"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	pb "repcircle.local/app/gen/activity/v1"
	"repcircle.local/app/gen/activity/v1/activityv1connect"
	"strings"
	"testing"
	"time"
)

func setup(t *testing.T) (*service, activityv1connect.ActivityServiceClient) {
	t.Helper()
	s, e := newService(filepath.Join(t.TempDir(), "state.json"))
	if e != nil {
		t.Fatal(e)
	}
	srv := httptest.NewServer(handler(s, t.TempDir()))
	t.Cleanup(srv.Close)
	return s, activityv1connect.NewActivityServiceClient(srv.Client(), srv.URL, connect.WithGRPCWeb())
}
func create(t *testing.T, c activityv1connect.ActivityServiceClient, name string) *pb.Membership {
	t.Helper()
	r, e := c.CreateGroup(context.Background(), connect.NewRequest(&pb.CreateGroupRequest{GroupName: name, Nickname: "Creator", Timezone: "Asia/Jerusalem"}))
	if e != nil {
		t.Fatal(e)
	}
	return r.Msg
}
func auth[T any](p *T, m *pb.Membership) *connect.Request[T] {
	r := connect.NewRequest(p)
	r.Header().Set("Authorization", "Bearer "+m.Token)
	return r
}
func today() string {
	loc, _ := time.LoadLocation("Asia/Jerusalem")
	return time.Now().In(loc).Format("2006-01-02")
}
func add(t *testing.T, c activityv1connect.ActivityServiceClient, m *pb.Membership, id string, days ...string) *pb.GroupSnapshot {
	t.Helper()
	d := today()
	if len(days) > 0 {
		d = days[0]
	}
	r, e := c.AddActivity(context.Background(), auth(&pb.AddActivityRequest{Activity: pb.Activity_ACTIVITY_SQUATS, Amount: 10, OperationId: id, Day: d}, m))
	if e != nil {
		t.Fatal(e)
	}
	return r.Msg
}
func TestGRPCWebStreamingPrivacyIdempotencyAndRestart(t *testing.T) {
	s, c := setup(t)
	a := create(t, c, "Friends")
	b := create(t, c, "Other group")
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	stream, e := c.WatchGroup(ctx, auth(&pb.WatchGroupRequest{}, a))
	if e != nil {
		t.Fatal(e)
	}
	defer stream.Close()
	if !stream.Receive() {
		t.Fatal(stream.Err())
	}
	if stream.Msg().Name != "Friends" {
		t.Fatal("wrong group")
	}
	id := randomID(16)
	add(t, c, a, id)
	if !stream.Receive() {
		t.Fatal(stream.Err())
	}
	if stream.Msg().Standings[0].Squats != 10 {
		t.Fatal("no live activity update")
	}
	result := add(t, c, a, id)
	if result.Standings[0].Squats != 10 {
		t.Fatal("retry doubled activity")
	}
	_, e = c.AddActivity(ctx, auth(&pb.AddActivityRequest{Activity: pb.Activity_ACTIVITY_SQUATS, Amount: 11, OperationId: id}, a))
	if connect.CodeOf(e) != connect.CodeAlreadyExists {
		t.Fatal("conflicting reuse accepted", e)
	}
	outsider := *b
	outsider.Token = strings.Replace(b.Token, b.GroupId, a.GroupId, 1)
	_, e = c.AddActivity(ctx, auth(&pb.AddActivityRequest{Activity: pb.Activity_ACTIVITY_SQUATS, Amount: 10, OperationId: randomID(16)}, &outsider))
	if connect.CodeOf(e) != connect.CodeUnauthenticated {
		t.Fatal("cross-group access", e)
	}
	reloaded, e := newService(s.path)
	if e != nil {
		t.Fatal(e)
	}
	if snapshot(reloaded.db.Groups[a.GroupId], s.now()).Standings[0].Squats != 10 {
		t.Fatal("lost persisted data")
	}
	bytes, _ := os.ReadFile(s.path)
	if strings.Contains(string(bytes), a.Token) || strings.Contains(string(bytes), a.Invite) {
		t.Fatal("bearer secret stored in plaintext")
	}
	stat, _ := os.Stat(s.path)
	if stat.Mode().Perm() != 0600 {
		t.Fatal("unsafe database permissions")
	}
}
func TestJoinRotateAndLiveMembership(t *testing.T) {
	_, c := setup(t)
	a := create(t, c, "Team")
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	stream, e := c.WatchGroup(ctx, auth(&pb.WatchGroupRequest{}, a))
	if e != nil {
		t.Fatal(e)
	}
	defer stream.Close()
	if !stream.Receive() {
		t.Fatal(stream.Err())
	}
	b, e := c.JoinGroup(ctx, connect.NewRequest(&pb.JoinGroupRequest{Invite: a.Invite, Nickname: "Friend"}))
	if e != nil {
		t.Fatal(e)
	}
	if !stream.Receive() || len(stream.Msg().Standings) != 2 {
		t.Fatal("join not streamed", stream.Err())
	}
	_, e = c.RotateInvite(ctx, auth(&pb.RotateInviteRequest{}, b.Msg))
	if connect.CodeOf(e) != connect.CodePermissionDenied {
		t.Fatal("non-owner rotated invitation")
	}
	rotated, e := c.RotateInvite(ctx, auth(&pb.RotateInviteRequest{}, a))
	if e != nil {
		t.Fatal(e)
	}
	_, e = c.JoinGroup(ctx, connect.NewRequest(&pb.JoinGroupRequest{Invite: a.Invite, Nickname: "Stranger"}))
	if connect.CodeOf(e) != connect.CodeNotFound {
		t.Fatal("revoked invitation works")
	}
	_, e = c.JoinGroup(ctx, connect.NewRequest(&pb.JoinGroupRequest{Invite: rotated.Msg.Invite, Nickname: "New friend"}))
	if e != nil {
		t.Fatal(e)
	}
	add(t, c, b.Msg, randomID(16))
}
func TestMidnightAndValidation(t *testing.T) {
	s, c := setup(t)
	now := time.Date(2026, 12, 7, 21, 59, 59, 0, time.UTC)
	s.now = func() time.Time { return now }
	a := create(t, c, "Daily")
	id := randomID(16)
	r := add(t, c, a, id, "2026-12-07")
	if r.Day != "2026-12-07" {
		t.Fatal(r.Day)
	}
	now = now.Add(2 * time.Second)
	r = add(t, c, a, id, "2026-12-07")
	if r.Day != "2026-12-08" || r.Standings[0].Squats != 0 {
		t.Fatal("previous-day retry counted today")
	}
	r = add(t, c, a, randomID(16), "2026-12-08")
	if r.Standings[0].Squats != 10 {
		t.Fatal("new day not counted")
	}
	for _, p := range []*pb.AddActivityRequest{{Activity: pb.Activity_ACTIVITY_STEPS, Amount: 0, OperationId: randomID(16)}, {Activity: 99, Amount: 10, OperationId: randomID(16)}, {Activity: pb.Activity_ACTIVITY_SQUATS, Amount: 1001, OperationId: randomID(16)}, {Activity: pb.Activity_ACTIVITY_STEPS, Amount: 10, OperationId: "not-an-id"}} {
		_, e := c.AddActivity(context.Background(), auth(p, a))
		if connect.CodeOf(e) != connect.CodeInvalidArgument {
			t.Fatal("invalid activity accepted", e)
		}
	}
	_, e := c.CreateGroup(context.Background(), connect.NewRequest(&pb.CreateGroupRequest{GroupName: "a", Nickname: "b", Timezone: "Not/AZone"}))
	if connect.CodeOf(e) != connect.CodeInvalidArgument {
		t.Fatal("invalid zone")
	}
}
func TestWriteFailureDoesNotApplyActivity(t *testing.T) {
	s, c := setup(t)
	a := create(t, c, "Durable")
	save := s.save
	s.save = func(database) error { return errors.New("disk full") }
	id := randomID(16)
	_, e := c.AddActivity(context.Background(), auth(&pb.AddActivityRequest{Activity: pb.Activity_ACTIVITY_SQUATS, Amount: 10, OperationId: id, Day: today()}, a))
	if connect.CodeOf(e) != connect.CodeInternal {
		t.Fatal(e)
	}
	if snapshot(s.db.Groups[a.GroupId], s.now()).Standings[0].Squats != 0 {
		t.Fatal("unsaved activity visible")
	}
	s.save = save
	r := add(t, c, a, id)
	if r.Standings[0].Squats != 10 {
		t.Fatal("retry failed")
	}
}
func TestRejectCrossOrigin(t *testing.T) {
	s, _ := setup(t)
	r := httptest.NewRequest(http.MethodPost, "http://example.test/activity.v1.ActivityService/CreateGroup", strings.NewReader("{}"))
	r.Header.Set("Origin", "https://unrelated.test")
	w := httptest.NewRecorder()
	handler(s, t.TempDir()).ServeHTTP(w, r)
	if w.Code != http.StatusForbidden {
		t.Fatal("cross origin accepted")
	}
}
func TestAnonymousReadDenied(t *testing.T) {
	_, c := setup(t)
	ctx, cancel := context.WithTimeout(context.Background(), time.Second)
	defer cancel()
	stream, e := c.WatchGroup(ctx, connect.NewRequest(&pb.WatchGroupRequest{}))
	if e == nil {
		defer stream.Close()
		if stream.Receive() {
			t.Fatal("anonymous snapshot")
		}
		e = stream.Err()
	}
	if connect.CodeOf(e) != connect.CodeUnauthenticated {
		t.Fatal(e)
	}
}

func TestDelayedRetryCannotCrossDayOrRetention(t *testing.T) {
	s, c := setup(t)
	now := time.Date(2026, 12, 7, 12, 0, 0, 0, time.UTC)
	s.now = func() time.Time { return now }
	a := create(t, c, "Retry safety")
	id := randomID(16)
	add(t, c, a, id, "2026-12-07")
	now = now.AddDate(0, 0, 9)
	add(t, c, a, randomID(16), "2026-12-16") // Prunes the old operation.
	_, e := c.AddActivity(context.Background(), auth(&pb.AddActivityRequest{Activity: pb.Activity_ACTIVITY_SQUATS, Amount: 10, OperationId: id, Day: "2026-12-07"}, a))
	if connect.CodeOf(e) != connect.CodeFailedPrecondition {
		t.Fatal("expired retry became a fresh entry", e)
	}
	_, e = c.AddActivity(context.Background(), auth(&pb.AddActivityRequest{Activity: pb.Activity_ACTIVITY_SQUATS, Amount: 10, OperationId: randomID(16), Day: "2026-12-07"}, a))
	if connect.CodeOf(e) != connect.CodeFailedPrecondition {
		t.Fatal("late first arrival counted on wrong day", e)
	}
	if snapshot(s.db.Groups[a.GroupId], now).Standings[0].Squats != 10 {
		t.Fatal("stale entry changed totals")
	}
}

func TestBearerPrefixAndConcurrentDuplicateWrites(t *testing.T) {
	s, c := setup(t)
	a := create(t, c, "Concurrent")
	p := &pb.AddActivityRequest{Activity: pb.Activity_ACTIVITY_SQUATS, Amount: 10, OperationId: randomID(16), Day: today()}
	r := connect.NewRequest(p)
	r.Header().Set("Authorization", a.Token)
	_, err := c.AddActivity(context.Background(), r)
	if connect.CodeOf(err) != connect.CodeUnauthenticated {
		t.Fatal("missing Bearer prefix accepted", err)
	}
	errs := make(chan error, 4)
	for i := 0; i < 4; i++ {
		go func() { _, e := c.AddActivity(context.Background(), auth(p, a)); errs <- e }()
	}
	for i := 0; i < 4; i++ {
		if e := <-errs; e != nil {
			t.Fatal(e)
		}
	}
	if snapshot(s.db.Groups[a.GroupId], s.now()).Standings[0].Squats != 10 {
		t.Fatal("concurrent retry duplicated activity")
	}
}
