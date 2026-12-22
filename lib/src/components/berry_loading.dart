import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';

class BerryLoading extends StatelessWidget {
  final double size;
  final double strokeWidth;
  final BerryColor? color;
  final bool _centered;

  const BerryLoading({
    super.key,
    this.size = 24,
    this.strokeWidth = 2.5,
    this.color,
  }) : _centered = false;

  const BerryLoading.centered({
    super.key,
    this.size = 24,
    this.strokeWidth = 2.5,
    this.color,
  }) : _centered = true;

  @override
  Widget build(BuildContext context) {
    final resolvedColor = color == null
        ? context.colors.primary
        : context.findColor(color!);

    final indicator = SizedBox.square(
      dimension: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        valueColor: AlwaysStoppedAnimation<Color>(resolvedColor),
      ),
    );

    return _centered ? Center(child: indicator) : indicator;
  }
}
