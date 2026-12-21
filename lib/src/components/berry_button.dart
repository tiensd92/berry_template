import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';

enum BerryButtonVariant { filled, outlined, text }

class BerryButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget? child;
  final String? text;
  final TextStyle? textStyle;
  final BerryColor color;
  final BerryButtonVariant variant;
  final EdgeInsets? padding;
  final double borderRadius;
  final BerryColor? disableColor;

  const BerryButton({
    super.key,
    this.onPressed,
    this.child,
    this.text,
    this.textStyle,
    BerryColor? color,
    BerryColor? backgroundColor,
    BerryColor? focusColor,
    BerryButtonVariant? variant,
    this.padding,
    this.borderRadius = 8,
    bool border = false,
    this.disableColor,
  }) : assert(
         child != null || text != null,
         'Either child or text must be provided.',
       ),
       color = color ?? backgroundColor ?? focusColor ?? BerryColor.blue500,
       variant =
           variant ??
           (border ? BerryButtonVariant.outlined : BerryButtonVariant.filled);

  const BerryButton.filled({
    super.key,
    this.onPressed,
    this.child,
    this.text,
    this.textStyle,
    BerryColor? color,
    BerryColor? backgroundColor,
    this.padding,
    this.borderRadius = 8,
    this.disableColor,
  }) : assert(
         child != null || text != null,
         'Either child or text must be provided.',
       ),
       color = color ?? backgroundColor ?? BerryColor.blue500,
       variant = BerryButtonVariant.filled;

  const BerryButton.outlined({
    super.key,
    this.onPressed,
    this.child,
    this.text,
    this.textStyle,
    BerryColor? color,
    BerryColor? backgroundColor,
    this.padding,
    this.borderRadius = 8,
    this.disableColor,
  }) : assert(
         child != null || text != null,
         'Either child or text must be provided.',
       ),
       color = color ?? backgroundColor ?? BerryColor.blue500,
       variant = BerryButtonVariant.outlined;

  const BerryButton.text({
    super.key,
    this.onPressed,
    this.child,
    this.text,
    this.textStyle,
    BerryColor? color,
    BerryColor? backgroundColor,
    this.padding,
    this.borderRadius = 8,
    this.disableColor,
  }) : assert(
         child != null || text != null,
         'Either child or text must be provided.',
       ),
       color = color ?? backgroundColor ?? BerryColor.blue500,
       variant = BerryButtonVariant.text;

  @override
  Widget build(BuildContext context) {
    final resolvedColor = context.findColor(color) ?? Colors.blue;
    final whiteColor = context.findColor(.white0) ?? Colors.white;

    final Color bgColor = switch (variant) {
      BerryButtonVariant.filled => resolvedColor,
      BerryButtonVariant.outlined => Colors.transparent,
      BerryButtonVariant.text => Colors.transparent,
    };

    final Color fgColor = switch (variant) {
      BerryButtonVariant.filled => whiteColor,
      BerryButtonVariant.outlined => resolvedColor,
      BerryButtonVariant.text => resolvedColor,
    };

    final BorderSide side = switch (variant) {
      BerryButtonVariant.filled => BorderSide.none,
      BerryButtonVariant.outlined => BorderSide(color: resolvedColor, width: 1),
      BerryButtonVariant.text => BorderSide.none,
    };

    final overlayColor = variant == BerryButtonVariant.filled
        ? whiteColor.withValues(alpha: 0.15)
        : resolvedColor.withValues(alpha: 0.15);

    Widget content;
    if (text != null) {
      content = Text(
        text!,
        style: (textStyle ?? BerryTextStyles.bodyMdMedium()).copyWith(
          color: fgColor,
        ),
      );
    } else {
      content = DefaultTextStyle.merge(
        style: TextStyle(color: fgColor),
        child: IconTheme.merge(
          data: IconThemeData(color: fgColor),
          child: child!,
        ),
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: bgColor,
        foregroundColor: fgColor,
        shadowColor: resolvedColor,
        surfaceTintColor: Colors.transparent,
        overlayColor: overlayColor,
        disabledBackgroundColor: disableColor == null
            ? Colors.transparent
            : context.findColor(disableColor!),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: side,
        ),
        padding:
            padding ?? const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
      child: content,
    );
  }
}
