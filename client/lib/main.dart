import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grpc/grpc_web.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:web/web.dart' as web;

import 'gen/activity/v1/activity.pbgrpc.dart';
import 'leaderboard.dart';

@JS('getBrowserTimeZone')
external JSString getBrowserTimeZone();
@JS('initialInvitation')
external JSString get initialInvitation;

void main() {
  runApp(const RepCircle());
}

class RepCircle extends StatelessWidget {
  const RepCircle({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'RepCircle',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xffb598ff),
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: const Color(0xff121017),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    ),
    home: const Home(),
  );
}

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final prefs = SharedPreferencesAsync();
  late final channel = GrpcWebClientChannel.xhr(
    Uri.parse(web.window.location.origin),
  );
  late final api = ActivityServiceClient(channel);
  final nickname = TextEditingController();
  final groupName = TextEditingController();
  final inviteInput = TextEditingController();
  final zone = TextEditingController();
  final amount = TextEditingController(text: '10');
  final random = Random.secure();
  final Map<String, Membership> memberships = {};
  final Map<String, String> groupNames = {};
  final Map<String, AddActivityRequest> pending = {};
  Membership? active;
  GroupSnapshot? board;
  StreamSubscription<GroupSnapshot>? subscription;
  Timer? retry;
  int generation = 0, retryCount = 0;
  bool loading = true,
      busy = false,
      connected = false,
      joining = false,
      storageOK = false;
  String? error;
  String status = 'Connecting…';
  Activity activity = Activity.ACTIVITY_SQUATS;

  @override
  void initState() {
    super.initState();
    unawaited(init());
  }

  @override
  void dispose() {
    generation++;
    retry?.cancel();
    subscription?.cancel();
    channel.shutdown();
    for (final c in [nickname, groupName, inviteInput, zone, amount]) {
      c.dispose();
    }
    super.dispose();
  }

  String operationId() => List.generate(
    16,
    (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();
  CallOptions options(Membership m, {bool stream = false}) => CallOptions(
    metadata: {'authorization': 'Bearer ${m.token}'},
    timeout: stream ? null : const Duration(seconds: 12),
  );
  Future<void> init() async {
    try {
      zone.text = getBrowserTimeZone().toDart;
      final invitation = initialInvitation.toDart;
      if (invitation.isNotEmpty) {
        inviteInput.text = invitation;
        joining = true;
      }
      await prefs.setBool('storage-check', true);
      storageOK = true;
      final raw = await prefs.getString('memberships');
      if (raw != null) {
        final saved = jsonDecode(raw) as List;
        for (final value in saved) {
          final m = Membership.fromJson(value['membership'] as String);
          memberships[m.groupId] = m;
          groupNames[m.groupId] = value['name'] as String;
        }
      }
      final pendingRaw = await prefs.getString('pending');
      if (pendingRaw != null) {
        final saved = jsonDecode(pendingRaw) as Map<String, dynamic>;
        for (final entry in saved.entries) {
          pending[entry.key] = AddActivityRequest.fromJson(
            entry.value as String,
          );
        }
      }
      final selected = await prefs.getString('selected');
      if (!joining && memberships.isNotEmpty) {
        active = memberships[selected] ?? memberships.values.first;
      }
    } catch (_) {
      error = 'Browser storage is unavailable or unreadable. Enable site storage before joining.';
      storageOK = false;
    }
    if (!mounted) return;
    setState(() {
      loading = false;
    });
    if (active != null) {
      watch();
    }
  }

  Future<void> saveMemberships() => prefs.setString(
    'memberships',
    jsonEncode(
      memberships.values
          .map(
            (m) => {
              'membership': m.writeToJson(),
              'name': groupNames[m.groupId] ?? 'Friends',
            },
          )
          .toList(),
    ),
  );
  Future<void> savePending() => prefs.setString(
    'pending',
    jsonEncode(pending.map((k, v) => MapEntry(k, v.writeToJson()))),
  );
  void watch() {
    final m = active;
    if (m == null) return;
    final version = ++generation;
    retry?.cancel();
    subscription?.cancel();
    setState(() {
      connected = false;
      status = 'Connecting…';
    });
    subscription = api
        .watchGroup(WatchGroupRequest(), options: options(m, stream: true))
        .listen(
          (value) {
            if (!mounted || version != generation) return;
            retryCount = 0;
            setState(() {
              board = value;
              connected = true;
              status = 'Live with your friends';
            });
          },
          onError: (Object failure) {
            if (!mounted || version != generation) return;
            if (failure is GrpcError &&
                failure.code == StatusCode.unauthenticated) {
              setState(() {
                connected = false;
                status = 'Membership unavailable';
                error =
                    'Ask the creator for a current invitation and join again.';
              });
            } else {
              reconnect(version);
            }
          },
          cancelOnError: true,
          onDone: () {
            if (mounted && version == generation) reconnect(version);
          },
        );
  }

  void reconnect(int version) {
    if (retry?.isActive ?? false) return;
    setState(() {
      connected = false;
      status = 'Offline · reconnecting';
    });
    retryCount++;
    final delay = min(30, 1 << min(retryCount, 5)) + random.nextInt(3);
    retry = Timer(Duration(seconds: delay), () {
      if (mounted && version == generation) watch();
    });
  }

  String message(Object failure) => failure is GrpcError
      ? (failure.message ?? 'Connection lost. Try again.')
      : 'Could not save or connect. Your unconfirmed activity is kept for retry.';
  Future<void> enroll() async {
    if (busy || !storageOK) return;
    final name = nickname.text.trim();
    if (name.isEmpty || (!joining && groupName.text.trim().isEmpty)) {
      setState(() {
        error = 'Choose a nickname${joining ? '' : ' and group name'}.';
      });
      return;
    }
    setState(() {
      busy = true;
      error = null;
    });
    try {
      String invitation = inviteInput.text.trim();
      if (invitation.contains('#join=')) {
        invitation = Uri.parse(invitation).fragment.substring(5);
      }
      if (joining) {
        final previous = memberships[invitation.split('.').first];
        if (previous != null) {
          active = previous;
          board = null;
          joining = false;
          watch();
          return;
        }
      }
      final m = joining
          ? await api.joinGroup(
              JoinGroupRequest(invite: invitation, nickname: name),
              options: CallOptions(timeout: const Duration(seconds: 12)),
            )
          : await api.createGroup(
              CreateGroupRequest(
                groupName: groupName.text.trim(),
                nickname: name,
                timezone: zone.text.trim(),
              ),
              options: CallOptions(timeout: const Duration(seconds: 12)),
            );
      memberships[m.groupId] = m;
      groupNames[m.groupId] = joining ? 'Friends' : groupName.text.trim();
      await saveMemberships();
      await prefs.setString('selected', m.groupId);
      if (!mounted) return;
      setState(() {
        active = m;
        board = null;
        joining = false;
      });
      watch();
    } catch (failure) {
      if (mounted) {
        setState(() {
          error = message(failure);
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          busy = false;
        });
      }
    }
  }

  Future<void> logActivity([int? quick]) async {
    final m = active;
    if (m == null || busy || !connected) return;
    final existing = pending[m.groupId];
    final value = quick ?? int.tryParse(amount.text);
    if (existing == null &&
        (value == null ||
            value < 1 ||
            value > (activity == Activity.ACTIVITY_STEPS ? 100000 : 1000))) {
      setState(() {
        error =
            'Enter a positive count, up to ${activity == Activity.ACTIVITY_STEPS ? 100000 : 1000}.';
      });
      return;
    }
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final request =
          existing ??
          AddActivityRequest(
            activity: activity,
            amount: value,
            operationId: operationId(),
            day: board!.day,
          );
      pending[m.groupId] = request;
      await savePending();
      final result = await api.addActivity(request, options: options(m));
      pending.remove(m.groupId);
      try {
        await savePending();
      } catch (_) {
        pending[m.groupId] = request;
        rethrow;
      }
      if (!mounted || active?.groupId != m.groupId) return;
      setState(() {
        board = result;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Activity saved'),
          duration: Duration(seconds: 2),
        ),
      );
    } catch (failure) {
      if (mounted) {
        setState(() {
          error = message(failure);
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          busy = false;
        });
      }
    }
  }

  Future<void> dismissPending() async {
    final m = active;
    if (m == null || busy) return;
    final yes = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Dismiss unconfirmed entry?'),
        content: const Text(
          'This does not undo saved activity. It may already have reached the leaderboard. Check your totals before logging it again.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Dismiss'),
          ),
        ],
      ),
    );
    if (yes != true || !mounted) return;
    final old = pending.remove(m.groupId);
    try {
      await savePending();
      if (mounted) {
        setState(() {
          error = null;
        });
      }
    } catch (failure) {
      if (old != null) pending[m.groupId] = old;
      if (mounted) {
        setState(() {
          error = message(failure);
        });
      }
    }
  }

  Future<void> selectGroup(Membership m) async {
    if (busy) return;
    setState(() {
      active = m;
      board = null;
      error = null;
    });
    watch();
    await prefs.setString('selected', m.groupId);
  }

  void showEntrance() {
    if (busy) return;
    generation++;
    retry?.cancel();
    subscription?.cancel();
    setState(() {
      active = null;
      board = null;
      connected = false;
      error = null;
      joining = false;
      inviteInput.clear();
    });
  }

  Future<void> showInvite() async {
    final m = active;
    if (m == null || board?.ownerId != m.memberId) return;
    if (m.invite.isEmpty) {
      await rotate();
      return;
    }
    final link = '${web.window.location.origin}/#join=${m.invite}';
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Invite your friends'),
        content: SizedBox(
          width: 280,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Semantics(
                label: 'Private group invitation QR code',
                image: true,
                child: ColoredBox(
                  color: Colors.white,
                  child: QrImageView(
                    data: link,
                    size: 240,
                    padding: const EdgeInsets.all(16),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Scan with your phone camera. Anyone with this QR can join. Keep it within your circle.',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: link));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Invitation copied')),
              );
            },
            child: const Text('Copy invitation'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> rotate() async {
    final m = active;
    if (m == null || busy || !connected) return;
    final yes = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Replace invitation?'),
        content: const Text(
          'Old QR codes and invitation links will stop working. Existing friends keep their membership.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Replace'),
          ),
        ],
      ),
    );
    if (yes != true || !mounted) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final invite = await api.rotateInvite(
        RotateInviteRequest(),
        options: options(m),
      );
      m.invite = invite.invite;
      await saveMemberships();
    } catch (failure) {
      if (mounted) {
        setState(() {
          error = message(failure);
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          busy = false;
        });
      }
    }
    if (mounted && error == null) await showInvite();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('RepCircle'),
      actions: [
        IconButton(
          tooltip: 'About and installation',
          icon: const Icon(Icons.info_outline),
          onPressed: () => showDialog<void>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Small circles. Daily progress.'),
              content: const Text(
                'Install: Android browser menu → Install app. iPhone Safari → Share → Add to Home Screen.\n\nNo accounts. Membership lives in this browser. Clearing site data loses access. QR invitations admit anyone holding them.\n\nCounts are entered by you, on trust. Walking is measured in steps, not GPS. No automatic pedometer.\n\nBoards reset at midnight in the group timezone. Internet is needed to join and save activity. Offline shell remains available.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: loading
              ? const Center(child: CircularProgressIndicator())
              : ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                  children: [
                    if (error != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Semantics(
                          liveRegion: true,
                          child: Card(
                            color: const Color(0xff432732),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Text(error!),
                            ),
                          ),
                        ),
                      ),
                    if (active == null) ...entrance() else ...dashboard(),
                  ],
                ),
        ),
      ),
    ),
  );
  List<Widget> entrance() => [
    const SizedBox(height: 20),
    const Icon(Icons.groups_rounded, size: 64, color: Color(0xffc3a7ff)),
    const SizedBox(height: 20),
    Text(
      'A little more.\nTogether.',
      style: Theme.of(context).textTheme.headlineLarge
          ?.copyWith(fontWeight: FontWeight.bold),
    ),
    const SizedBox(height: 12),
    const Text(
      'Squats, pushups, steps. A daily leaderboard just for your friends.',
    ),
    const SizedBox(height: 28),
    SegmentedButton<bool>(
      segments: const [
        ButtonSegment(value: false, label: Text('Create a circle')),
        ButtonSegment(value: true, label: Text('Join by QR')),
      ],
      selected: {joining},
      onSelectionChanged: busy
          ? null
          : (s) => setState(() {
              joining = s.first;
              error = null;
            }),
    ),
    const SizedBox(height: 20),
    TextField(
      controller: nickname,
      maxLength: 40,
      textCapitalization: TextCapitalization.words,
      decoration: const InputDecoration(labelText: 'Your nickname'),
    ),
    const SizedBox(height: 12),
    if (!joining) ...[
      TextField(
        controller: groupName,
        maxLength: 40,
        textCapitalization: TextCapitalization.words,
        decoration: const InputDecoration(labelText: 'Circle name'),
      ),
      const SizedBox(height: 12),
      TextField(
        controller: zone,
        decoration: const InputDecoration(
          labelText: 'Group timezone',
          helperText: 'Shared midnight for everyone. IANA name.',
        ),
      ),
    ] else ...[
      TextField(
        controller: inviteInput,
        decoration: const InputDecoration(
          labelText: 'Invitation',
          helperText: 'Scan the QR with your phone camera, or paste its link.',
        ),
      ),
    ],
    const SizedBox(height: 20),
    FilledButton.icon(
      onPressed: busy || !storageOK ? null : enroll,
      icon: Icon(joining ? Icons.qr_code : Icons.add),
      label: Text(
        busy
            ? 'Working…'
            : joining
            ? 'Join circle'
            : 'Create circle',
      ),
    ),
    const SizedBox(height: 16),
    const Text(
      'No signup. Your membership stays on this device. Keep your browser data to keep access.',
      style: TextStyle(color: Color(0xffb5aabd)),
    ),
    if (memberships.isNotEmpty) ...[
      const SizedBox(height: 28),
      const Text('Your circles'),
      for (final m in memberships.values)
        ListTile(
          title: Text(groupNames[m.groupId] ?? 'Friends'),
          trailing: const Icon(Icons.chevron_right),
          onTap: busy ? null : () => selectGroup(m),
        ),
    ],
  ];
  List<Widget> dashboard() {
    final m = active!;
    final data = board;
    final people = ranked(data?.standings ?? [], activity);
    final label = activity == Activity.ACTIVITY_SQUATS
        ? 'squats'
        : activity == Activity.ACTIVITY_PUSHUPS
        ? 'pushups'
        : 'steps';
    final existing = pending[m.groupId];
    return [
      Row(
        children: [
          Expanded(
            child: Text(
              data?.name ?? groupNames[m.groupId] ?? 'Friends',
              style: Theme.of(context).textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          IconButton(
            tooltip: 'Your circles',
            onPressed: busy ? null : showEntrance,
            icon: const Icon(Icons.grid_view_rounded),
          ),
        ],
      ),
      const SizedBox(height: 8),
      Semantics(
        liveRegion: true,
        child: Row(
          children: [
            Icon(
              connected ? Icons.circle : Icons.cloud_off,
              size: 12,
              color: connected ? const Color(0xff90dfa0) : Colors.orangeAccent,
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(status)),
          ],
        ),
      ),
      const SizedBox(height: 8),
      if (data != null)
        Text(
          '${data.day} · ${data.timezone}',
          style: const TextStyle(color: Color(0xffb5aabd)),
        ),
      const SizedBox(height: 24),
      SegmentedButton<Activity>(
        segments: const [
          ButtonSegment(value: Activity.ACTIVITY_SQUATS, label: Text('Squats')),
          ButtonSegment(
            value: Activity.ACTIVITY_PUSHUPS,
            label: Text('Pushups'),
          ),
          ButtonSegment(value: Activity.ACTIVITY_STEPS, label: Text('Steps')),
        ],
        selected: {activity},
        onSelectionChanged: busy
            ? null
            : (s) => setState(() {
                activity = s.first;
                amount.text = activity == Activity.ACTIVITY_STEPS
                    ? '1000'
                    : '10';
              }),
      ),
      const SizedBox(height: 20),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Every ${activity == Activity.ACTIVITY_SQUATS
                    ? 'squat'
                    : activity == Activity.ACTIVITY_PUSHUPS
                    ? 'pushup'
                    : 'step'} counts.',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              if (existing != null) ...[
                Text(
                  'Unconfirmed entry: ${existing.amount} ${existing.activity == Activity.ACTIVITY_STEPS
                      ? 'steps'
                      : existing.activity == Activity.ACTIVITY_PUSHUPS
                      ? 'pushups'
                      : 'squats'}. Retry safely; it is never counted twice.',
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: busy || !connected ? null : () => logActivity(),
                  child: Text(busy ? 'Saving…' : 'Retry entry'),
                ),
                TextButton(
                  onPressed: busy ? null : dismissPending,
                  child: const Text('Dismiss entry'),
                ),
              ] else ...[
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: amount,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(labelText: 'Add $label'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    FilledButton(
                      onPressed: busy || !connected
                          ? null
                          : () => logActivity(),
                      child: Text(busy ? 'Saving…' : 'Log it'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final n
                        in activity == Activity.ACTIVITY_STEPS
                            ? [500, 1000, 2000]
                            : [5, 10, 20])
                      ActionChip(
                        label: Text('+$n'),
                        onPressed: busy || !connected
                            ? null
                            : () => logActivity(n),
                      ),
                  ],
                ),
              ],
              if (!connected)
                const Padding(
                  padding: EdgeInsets.only(top: 12),
                  child: Text('Reconnect to save activity.'),
                ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 20),
      Text(
        'Today’s leaderboard',
        style: Theme.of(context).textTheme.titleLarge,
      ),
      const SizedBox(height: 12),
      if (data == null)
        const Padding(
          padding: EdgeInsets.all(24),
          child: Text('Waiting for your circle…'),
        ),
      for (var i = 0; i < people.length; i++)
        Card(
          color: people[i].memberId == m.memberId
              ? const Color(0xff30233f)
              : null,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xff453254),
              child: Text('${position(people, i, activity)}'),
            ),
            title: Text(
              '${people[i].nickname}${people[i].memberId == m.memberId ? ' (you)' : ''}',
            ),
            trailing: Text(
              '${score(people[i], activity)}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            subtitle: Text(label),
          ),
        ),
      const SizedBox(height: 20),
      if (data?.ownerId == m.memberId) ...[
        OutlinedButton.icon(
          onPressed: busy ? null : showInvite,
          icon: const Icon(Icons.qr_code_2),
          label: const Text('Invite friends'),
        ),
        TextButton(
          onPressed: busy || !connected ? null : rotate,
          child: const Text('Replace invitation'),
        ),
      ],
      const Text(
        'Private circle · self-reported activity · a fresh start every day',
        textAlign: TextAlign.center,
        style: TextStyle(color: Color(0xffb5aabd), fontSize: 12),
      ),
    ];
  }
}
