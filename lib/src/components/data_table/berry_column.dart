class BerryColumn {
  final String text;
  final double ratioWidth;
  final bool bold;
  final String? sortKey;

  const BerryColumn({
    required this.text,
    this.ratioWidth = 1,
    this.bold = false,
    this.sortKey,
  });
}
