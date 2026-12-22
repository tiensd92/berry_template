import 'dart:ui' show PathMetric;

import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import '../resources/resources.dart';
import 'berry_icon_button.dart';
import 'berry_text.dart';

enum BerryAlertSeverity { info, success, warning, error }

enum BerryAlertVariant { soft, outlined, dashed, filled }

class BerryAlert extends StatelessWidget {
  final String message;
  final String? title;
  final BerryAlertSeverity severity;
  final BerryAlertVariant variant;
  final VoidCallback? onClose;
  final Widget? action;

  const BerryAlert(
    this.message, {
    super.key,
    this.title,
    this.severity = BerryAlertSeverity.info,
    this.variant = BerryAlertVariant.soft,
    this.onClose,
    this.action,
  });

  const BerryAlert.info(
    this.message, {
    super.key,
    this.title,
    this.variant = BerryAlertVariant.soft,
    this.onClose,
    this.action,
  }) : severity = BerryAlertSeverity.info;

  const BerryAlert.success(
    this.message, {
    super.key,
    this.title,
    this.variant = BerryAlertVariant.soft,
    this.onClose,
    this.action,
  }) : severity = BerryAlertSeverity.success;

  const BerryAlert.warning(
    this.message, {
    super.key,
    this.title,
    this.variant = BerryAlertVariant.soft,
    this.onClose,
    this.action,
  }) : severity = BerryAlertSeverity.warning;

  const BerryAlert.error(
    this.message, {
    super.key,
    this.title,
    this.variant = BerryAlertVariant.soft,
    this.onClose,
    this.action,
  }) : severity = BerryAlertSeverity.error;

  (Color bg, Color fg) _resolvePair(BerryColors colors) => switch (severity) {
    BerryAlertSeverity.info => (colors.infoBg, colors.infoFg),
    BerryAlertSeverity.success => (colors.successBg, colors.successFg),
    BerryAlertSeverity.warning => (colors.warningBg, colors.warningFg),
    BerryAlertSeverity.error => (colors.errorBg, colors.errorFg),
  };

  Widget _buildIcon(Color color) {
    final filter = ColorFilter.mode(color, BlendMode.srcIn);
    return switch (severity) {
      BerryAlertSeverity.info => Assets.icons.information.svg(
        colorFilter: filter,
      ),
      BerryAlertSeverity.success => Assets.icons.success.svg(
        colorFilter: filter,
      ),
      BerryAlertSeverity.warning => Assets.icons.warning.svg(
        colorFilter: filter,
      ),
      BerryAlertSeverity.error => Assets.icons.error.svg(colorFilter: filter),
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (softBg, accentFg) = _resolvePair(colors);

    final Color bg = switch (variant) {
      BerryAlertVariant.soft => softBg,
      BerryAlertVariant.outlined => Colors.transparent,
      BerryAlertVariant.dashed => softBg.withValues(alpha: 0.45),
      BerryAlertVariant.filled => accentFg,
    };

    final Color fg = variant == BerryAlertVariant.filled
        ? (ThemeData.estimateBrightnessForColor(accentFg) == Brightness.light
              ? BerryPalette.slate900
              : colors.onPrimary)
        : accentFg;

    final content = Container(
      padding: const EdgeInsets.symmetric(
        horizontal: BerrySpacing.lg,
        vertical: BerrySpacing.md,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(BerryRadii.md),
        border: variant == BerryAlertVariant.outlined
            ? Border.all(color: accentFg, width: 1)
            : null,
      ),
      child: Row(
        crossAxisAlignment: title != null
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        spacing: BerrySpacing.md,
        children: [
          _buildIcon(fg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              spacing: BerrySpacing.xs,
              children: [
                if (title != null)
                  BerryText(title!, style: BerryTextStyles.h5Bold(color: fg)),
                BerryText(
                  message,
                  style: BerryTextStyles.bodySmRegular(color: fg),
                ),
              ],
            ),
          ),
          ?action,
          if (onClose != null)
            BerryIconButton.close(
              color: fg,
              size: 24,
              iconSize: 14,
              onPressed: onClose,
            ),
        ],
      ),
    );

    if (variant == BerryAlertVariant.dashed) {
      return CustomPaint(
        painter: _DashedRRectPainter(color: accentFg, radius: BerryRadii.md),
        child: content,
      );
    }

    return content;
  }
}

class _DashedRRectPainter extends CustomPainter {
  final Color color;
  final double radius;

  const _DashedRRectPainter({required this.color, required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)),
      );

    const dashLength = 5.0;
    const gapLength = 4.0;
    for (final PathMetric metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = (distance + dashLength).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance = next + gapLength;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRRectPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}
