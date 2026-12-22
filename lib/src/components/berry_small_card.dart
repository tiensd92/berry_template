import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import '../resources/resources.dart';
import 'berry_icon_button.dart';
import 'berry_text.dart';

class BerrySmallCard extends StatelessWidget {
  final Widget icon;
  final BerryColor? bgColorIcon;
  final Widget background;
  final String? content;
  final String label;
  final BerryColor? contentColor;
  final BerryColor? labelColor;
  final Widget? nextIcon;

  const BerrySmallCard({
    super.key,
    required this.icon,
    this.bgColorIcon,
    required this.background,
    this.content,
    required this.label,
    this.contentColor,
    this.labelColor,
    this.nextIcon,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          Positioned.fill(child: background),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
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
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: icon,
                ),
                SizedBox(width: 16),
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
      background: Assets.images.bgSmallCardBlue.svg(fit: .cover),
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
    return BerrySmallCard(
      key: key,
      content: content,
      icon: icon,
      background: Assets.images.bgSmallCardWhite.svg(fit: .cover),
      label: label,
      bgColorIcon: .warningFg,
      labelColor: .textHeading,
      contentColor: .textSecondary,
      nextIcon: onNext == null
          ? null
          : BerryIconButton.nextWhite(onPressed: onNext),
    );
  }
}
