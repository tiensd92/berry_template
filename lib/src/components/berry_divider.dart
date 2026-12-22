import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';

class BerryDivider extends StatelessWidget {
  final double height;
  final double thickness;
  final double? indent;
  final double? endIndent;
  final BerryColor? color;
  final bool _isVertical;

  const BerryDivider({
    super.key,
    this.height = 1,
    this.thickness = 1,
    this.indent,
    this.endIndent,
    this.color,
  }) : _isVertical = false;

  const BerryDivider.vertical({
    super.key,
    double width = 1,
    this.thickness = 1,
    this.indent,
    this.endIndent,
    this.color,
  }) : height = width,
       _isVertical = true;

  @override
  Widget build(BuildContext context) {
    final resolvedColor = color == null
        ? context.colors.border
        : context.findColor(color!);

    if (_isVertical) {
      return VerticalDivider(
        width: height,
        thickness: thickness,
        indent: indent,
        endIndent: endIndent,
        color: resolvedColor,
      );
    }

    return Divider(
      height: height,
      thickness: thickness,
      indent: indent,
      endIndent: endIndent,
      color: resolvedColor,
    );
  }
}
