import 'package:flutter_test/flutter_test.dart';
import 'package:repcircle/gen/activity/v1/activity.pb.dart';
import 'package:repcircle/leaderboard.dart';

void main() {
  test('Ranks each activity separately and shares ranks on ties', () {
    final people = [
      Standing(memberId: '1', nickname: 'B', squats: 10, steps: 100),
      Standing(memberId: '2', nickname: 'A', squats: 10, steps: 200),
      Standing(memberId: '3', nickname: 'C', squats: 5, steps: 300),
    ];
    final squats = ranked(people, Activity.ACTIVITY_SQUATS);
    expect(squats.map((p) => p.nickname), ['A', 'B', 'C']);
    expect(
      [
        for (var i = 0; i < 3; i++)
          position(squats, i, Activity.ACTIVITY_SQUATS),
      ],
      [1, 1, 3],
    );
    expect(ranked(people, Activity.ACTIVITY_STEPS).first.nickname, 'C');
    expect(people.first.nickname, 'B');
  });
}
