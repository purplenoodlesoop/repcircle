extension AmountText on String {
  static const most = 1000000;

  int? get amount => switch (int.tryParse(trim())) {
    final count? when count >= 1 && count <= most => count,
    _ => null,
  };
}
