import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import '../resources/resources.dart';
import 'berry_text.dart';

enum BerryMessageVariant {
  error,
  success,
  warning,
  information;

  Color backgroundColor(BerryColors colors) => switch (this) {
    .error => colors.errorBg,
    .success => colors.successBg,
    .warning => colors.warningBg,
    .information => colors.infoBg,
  };

  Color textColor(BerryColors colors) => switch (this) {
    .error => colors.errorFg,
    .success => colors.successFg,
    .warning => colors.warningFg,
    .information => colors.infoFg,
  };

  Widget icon(BerryColors colors) {
    final tint = ColorFilter.mode(textColor(colors), BlendMode.srcIn);
    return switch (this) {
      .error => Assets.icons.error.svg(colorFilter: tint),
      .success => Assets.icons.success.svg(colorFilter: tint),
      .warning => Assets.icons.warning.svg(colorFilter: tint),
      .information => Assets.icons.information.svg(colorFilter: tint),
    };
  }
}

class BerryMessage extends StatelessWidget {
  final String message;
  final BerryMessageVariant variant;

  const BerryMessage(this.message, {super.key, this.variant = .information});

  const BerryMessage.error(this.message, {super.key}) : variant = .error;

  const BerryMessage.success(this.message, {super.key}) : variant = .success;

  const BerryMessage.warning(this.message, {super.key}) : variant = .warning;

  const BerryMessage.information(this.message, {super.key})
    : variant = .information;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fg = variant.textColor(colors);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: BerrySpacing.md,
        vertical: BerrySpacing.sm,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(BerryRadii.md),
        color: variant.backgroundColor(colors),
        border: Border.all(color: fg.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: BerrySpacing.sm,
        children: [
          variant.icon(colors),
          Flexible(
            child: BerryText(
              message,
              style: BerryTextStyles.bodySmRegular(color: fg),
            ),
          ),
        ],
      ),
    );
  }
}
