import "package:freezed_annotation/freezed_annotation.dart";

part "invite_link.freezed.dart";

@freezed
abstract class InviteLink with _$InviteLink {
  const factory InviteLink({required String code}) = _InviteLink;

  const InviteLink._();

  static InviteLink? parse(String fragment) {
    final body = fragment.startsWith("#") ? fragment.substring(1) : fragment;
    if (!body.startsWith("join=")) {
      return null;
    }
    final code = Uri.decodeQueryComponent(body.substring("join=".length));
    return code.isEmpty ? null : InviteLink(code: code);
  }

  String get fragment => "#join=${Uri.encodeQueryComponent(code)}";

  String at(String origin) => "$origin/$fragment";
}
