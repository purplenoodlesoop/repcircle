import 'gen/activity/v1/activity.pb.dart';

int score(Standing person, Activity activity) => switch (activity) {
  Activity.ACTIVITY_SQUATS => person.squats,
  Activity.ACTIVITY_PUSHUPS => person.pushups,
  _ => person.steps,
};
List<Standing> ranked(Iterable<Standing> people, Activity activity) {
  final result = people.toList();
  result.sort((a, b) {
    final comparison = score(b, activity).compareTo(score(a, activity));
    if (comparison != 0) return comparison;
    final name = a.nickname.toLowerCase().compareTo(b.nickname.toLowerCase());
    return name != 0 ? name : a.memberId.compareTo(b.memberId);
  });
  return result;
}

int position(List<Standing> people, int index, Activity activity) {
  final value = score(people[index], activity);
  return people.indexWhere((person) => score(person, activity) == value) + 1;
}
