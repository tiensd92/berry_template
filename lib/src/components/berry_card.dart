import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';

class BerryCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BerryColor? color;
  final double borderRadius;
  final bool showBorder;
  final Clip clipBehavior;

  const BerryCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.color,
    this.borderRadius = BerryRadii.lg,
    this.showBorder = true,
    this.clipBehavior = Clip.none,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final resolvedColor = color == null
        ? colors.cardBg
        : context.findColor(color!);

    Widget content = child;
    if (padding != null) {
      content = Padding(padding: padding!, child: content);
    }

    final card = Material(
      color: resolvedColor,
      surfaceTintColor: Colors.transparent,
      clipBehavior: clipBehavior,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        side: showBorder
            ? BorderSide(color: colors.border, width: 1)
            : BorderSide.none,
      ),
      child: content,
    );

    return margin != null ? Padding(padding: margin!, child: card) : card;
  }
}
