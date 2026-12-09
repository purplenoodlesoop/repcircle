import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:repcircle/storage/database.dart";

part "circle.freezed.dart";

@freezed
abstract class Circle with _$Circle {
  const factory Circle({
    required String groupId,
    required String memberId,
    required String token,
    required String invite,
    required String name,
    required String nickname,
    required bool creator,
  }) = _Circle;

  const Circle._();

  factory Circle.fromRow(CircleRow row) => Circle(
    groupId: row.groupId,
    memberId: row.memberId,
    token: row.token,
    invite: row.invite,
    name: row.name,
    nickname: row.nickname,
    creator: row.creator,
  );

  String get title => name.isEmpty
      ? "Circle ${groupId.substring(0, groupId.length.clamp(0, 6))}"
      : name;

  Circle invitedBy(String code) => copyWith(invite: code);

  Circle named(String received) => copyWith(name: received);
}

@freezed
sealed class Circles with _$Circles {
  const factory Circles.loading() = CirclesLoading;

  const factory Circles.loaded(IList<Circle> all) = CirclesLoaded;

  const Circles._();

  IList<Circle> get known => switch (this) {
    CirclesLoading() => const IListConst([]),
    CirclesLoaded(:final all) => all,
  };

  Circles withCircle(Circle circle) => switch (this) {
    CirclesLoading() => this,
    CirclesLoaded(:final all) => Circles.loaded(
      all.any((c) => c.groupId == circle.groupId)
          ? all.map((c) => c.groupId == circle.groupId ? circle : c).toIList()
          : all.add(circle),
    ),
  };

  Circle? pick(String? groupId) =>
      known.where((c) => c.groupId == groupId).firstOrNull ?? known.firstOrNull;
}
