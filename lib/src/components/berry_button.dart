import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';

enum BerryButtonVariant { filled, outlined, text, soft }

enum BerryButtonSize { small, medium, large }

class BerryButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget? child;
  final String? text;
  final TextStyle? textStyle;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final bool isLoading;
  final BerryButtonSize size;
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
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.size = BerryButtonSize.medium,
    BerryColor? color,
    BerryColor? backgroundColor,
    BerryColor? focusColor,
    BerryButtonVariant? variant,
    this.padding,
    this.borderRadius = BerryRadii.md,
    bool border = false,
    this.disableColor,
  }) : assert(
         child != null || text != null,
         'Either child or text must be provided.',
       ),
       color = color ?? backgroundColor ?? focusColor ?? BerryColor.primary,
       variant =
           variant ??
           (border ? BerryButtonVariant.outlined : BerryButtonVariant.filled);

  const BerryButton.filled({
    super.key,
    this.onPressed,
    this.child,
    this.text,
    this.textStyle,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.size = BerryButtonSize.medium,
    BerryColor? color,
    BerryColor? backgroundColor,
    this.padding,
    this.borderRadius = BerryRadii.md,
    this.disableColor,
  }) : assert(
         child != null || text != null,
         'Either child or text must be provided.',
       ),
       color = color ?? backgroundColor ?? BerryColor.primary,
       variant = BerryButtonVariant.filled;

  const BerryButton.outlined({
    super.key,
    this.onPressed,
    this.child,
    this.text,
    this.textStyle,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.size = BerryButtonSize.medium,
    BerryColor? color,
    BerryColor? backgroundColor,
    this.padding,
    this.borderRadius = BerryRadii.md,
    this.disableColor,
  }) : assert(
         child != null || text != null,
         'Either child or text must be provided.',
       ),
       color = color ?? backgroundColor ?? BerryColor.primary,
       variant = BerryButtonVariant.outlined;

  const BerryButton.text({
    super.key,
    this.onPressed,
    this.child,
    this.text,
    this.textStyle,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.size = BerryButtonSize.medium,
    BerryColor? color,
    BerryColor? backgroundColor,
    this.padding,
    this.borderRadius = BerryRadii.md,
    this.disableColor,
  }) : assert(
         child != null || text != null,
         'Either child or text must be provided.',
       ),
       color = color ?? backgroundColor ?? BerryColor.primary,
       variant = BerryButtonVariant.text;

  const BerryButton.soft({
    super.key,
    this.onPressed,
    this.child,
    this.text,
    this.textStyle,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.size = BerryButtonSize.medium,
    BerryColor? color,
    BerryColor? backgroundColor,
    this.padding,
    this.borderRadius = BerryRadii.md,
    this.disableColor,
  }) : assert(
         child != null || text != null,
         'Either child or text must be provided.',
       ),
       color = color ?? backgroundColor ?? BerryColor.primary,
       variant = BerryButtonVariant.soft;

  EdgeInsets get _defaultPadding => switch (size) {
    BerryButtonSize.small => const EdgeInsets.symmetric(
      vertical: 8,
      horizontal: 12,
    ),
    BerryButtonSize.medium => const EdgeInsets.symmetric(
      vertical: 12,
      horizontal: 16,
    ),
    BerryButtonSize.large => const EdgeInsets.symmetric(
      vertical: 14,
      horizontal: 22,
    ),
  };

  double get _spinnerSize => switch (size) {
    BerryButtonSize.small => 14,
    BerryButtonSize.medium => 16,
    BerryButtonSize.large => 18,
  };

  @override
  Widget build(BuildContext context) {
    final resolvedColor = context.findColor(color);
    final whiteColor = context.colors.onPrimary;

    final Color bgColor = switch (variant) {
      BerryButtonVariant.filled => resolvedColor,
      BerryButtonVariant.outlined => Colors.transparent,
      BerryButtonVariant.text => Colors.transparent,
      BerryButtonVariant.soft => resolvedColor.withValues(alpha: 0.14),
    };

    final Color filledFg =
        ThemeData.estimateBrightnessForColor(resolvedColor) == Brightness.light
        ? BerryPalette.slate900
        : whiteColor;

    final Color fgColor = switch (variant) {
      BerryButtonVariant.filled => filledFg,
      BerryButtonVariant.outlined => resolvedColor,
      BerryButtonVariant.text => resolvedColor,
      BerryButtonVariant.soft => resolvedColor,
    };

    final BorderSide side = switch (variant) {
      BerryButtonVariant.filled => BorderSide.none,
      BerryButtonVariant.outlined => BorderSide(color: resolvedColor, width: 1),
      BerryButtonVariant.text => BorderSide.none,
      BerryButtonVariant.soft => BorderSide(
        color: resolvedColor.withValues(alpha: 0.35),
        width: 1,
      ),
    };

    final overlayColor = variant == BerryButtonVariant.filled
        ? filledFg.withValues(alpha: 0.15)
        : resolvedColor.withValues(alpha: 0.15);

    Widget labelWidget;
    if (text != null) {
      labelWidget = Text(
        text!,
        style: (textStyle ?? BerryTextStyles.bodyMdMedium()).copyWith(
          color: fgColor,
        ),
      );
    } else {
      labelWidget = DefaultTextStyle.merge(
        style: TextStyle(color: fgColor),
        child: IconTheme.merge(
          data: IconThemeData(color: fgColor),
          child: child!,
        ),
      );
    }

    final Widget? effectiveLeading = isLoading
        ? SizedBox.square(
            dimension: _spinnerSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(fgColor),
            ),
          )
        : leadingIcon;

    final Widget content = (effectiveLeading == null && trailingIcon == null)
        ? labelWidget
        : Row(
            mainAxisSize: MainAxisSize.min,
            spacing: BerrySpacing.sm,
            children: [
              if (effectiveLeading != null)
                IconTheme.merge(
                  data: IconThemeData(color: fgColor, size: 18),
                  child: effectiveLeading,
                ),
              Flexible(child: labelWidget),
              if (trailingIcon != null)
                IconTheme.merge(
                  data: IconThemeData(color: fgColor, size: 18),
                  child: trailingIcon!,
                ),
            ],
          );

    final effectiveOnPressed = isLoading ? null : onPressed;

    final Color resolvedDisabledBg = disableColor != null
        ? context.findColor(disableColor!)
        : switch (variant) {
            BerryButtonVariant.filled => bgColor.withValues(
              alpha: isLoading ? 0.7 : 0.45,
            ),
            BerryButtonVariant.soft => bgColor.withValues(
              alpha: isLoading ? 0.7 : 0.45,
            ),
            BerryButtonVariant.outlined => Colors.transparent,
            BerryButtonVariant.text => Colors.transparent,
          };

    return ElevatedButton(
      onPressed: effectiveOnPressed,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: bgColor,
        foregroundColor: fgColor,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        overlayColor: overlayColor,
        disabledBackgroundColor: resolvedDisabledBg,
        disabledForegroundColor: fgColor.withValues(alpha: 0.7),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: side,
        ),
        padding: padding ?? _defaultPadding,
      ),
      child: content,
    );
  }
}
