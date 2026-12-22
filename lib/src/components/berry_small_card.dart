import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import '../resources/resources.dart';
import 'berry_icon_button.dart';
import 'berry_text.dart';

class BerrySmallCard extends StatelessWidget {
  final Widget icon;
  final BerryColor? bgColorIcon;
  final Widget? background;
  final bool useSurfaceBackground;
  final String? content;
  final String label;
  final BerryColor? contentColor;
  final BerryColor? labelColor;
  final Widget? nextIcon;

  const BerrySmallCard({
    super.key,
    required this.icon,
    this.bgColorIcon,
    this.background,
    this.useSurfaceBackground = false,
    this.content,
    required this.label,
    this.contentColor,
    this.labelColor,
    this.nextIcon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = context.colors;

    final Widget effectiveBackground;
    if (useSurfaceBackground) {
      effectiveBackground = isDark
          ? Container(
              decoration: BoxDecoration(
                color: colors.cardBg,
                borderRadius: BorderRadius.circular(BerryRadii.lg),
                border: Border.all(color: colors.border),
              ),
            )
          : Assets.images.bgSmallCardWhite.svg(fit: BoxFit.cover);
    } else {
      effectiveBackground =
          background ?? ColoredBox(color: colors.cardBg);
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(BerryRadii.lg),
      child: Stack(
        children: [
          Positioned.fill(child: effectiveBackground),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: bgColorIcon == null
                        ? null
                        : context.findColor(bgColorIcon!),
                    borderRadius: BorderRadius.circular(BerryRadii.md),
                  ),
                  child: icon,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        spacing: 6,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          BerryText.h4Bold(content ?? '', color: labelColor),
                          ?nextIcon,
                        ],
                      ),
                      BerryText.mediumH6(label, color: contentColor),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  factory BerrySmallCard.blue({
    Key? key,
    required String label,
    required Widget icon,
    required String content,
    VoidCallback? onNext,
  }) {
    return BerrySmallCard(
      key: key,
      content: content,
      icon: icon,
      background: Assets.images.bgSmallCardBlue.svg(fit: BoxFit.cover),
      label: label,
      bgColorIcon: .blue800,
      labelColor: .white,
      contentColor: .blue50,
      nextIcon: onNext == null
          ? null
          : BerryIconButton.nextBlue(onPressed: onNext),
    );
  }

  factory BerrySmallCard.white({
    Key? key,
    required String label,
    required Widget icon,
    required String content,
    VoidCallback? onNext,
  }) {
    return BerrySmallCard.surface(
      key: key,
      label: label,
      icon: icon,
      content: content,
      onNext: onNext,
    );
  }

  factory BerrySmallCard.surface({
    Key? key,
    required String label,
    required Widget icon,
    required String content,
    VoidCallback? onNext,
  }) {
    return BerrySmallCard(
      key: key,
      content: content,
      icon: icon,
      useSurfaceBackground: true,
      label: label,
      bgColorIcon: .warningBg,
      labelColor: .textHeading,
      contentColor: .textSecondary,
      nextIcon: onNext == null
          ? null
          : BerryIconButton.nextWhite(onPressed: onNext),
    );
  }
}
