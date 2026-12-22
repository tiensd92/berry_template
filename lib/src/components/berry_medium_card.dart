import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import '../resources/resources.dart';
import 'berry_icon_button.dart';
import 'berry_text.dart';

class BerryMediumCard extends StatelessWidget {
  final Widget icon;
  final BerryColor? bgColorIcon;
  final Widget background;
  final String? content;
  final String label;
  final List<Widget>? actions;
  final BerryColor? contentColor;
  final Widget? nextIcon;

  const BerryMediumCard({
    super.key,
    required this.icon,
    this.bgColorIcon,
    required this.background,
    this.content,
    required this.label,
    this.actions,
    this.contentColor,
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
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                SizedBox(height: 16),
                Row(
                  spacing: 6,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BerryText.h1Bold(content ?? '', color: .white0),
                    ?nextIcon,
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: BerryText.mediumH3(label, color: contentColor),
                ),
              ],
            ),
          ),
          if (actions?.isNotEmpty == true)
            Positioned(
              right: 15,
              top: 15,
              child: Row(spacing: 10, children: actions!),
            ),
        ],
      ),
    );
  }

  factory BerryMediumCard.violet({
    Key? key,
    required String label,
    required Widget icon,
    required String content,
    List<Widget>? actions,
    VoidCallback? onNext,
  }) {
    return BerryMediumCard(
      key: key,
      content: content,
      icon: icon,
      background: Assets.images.bgMediumCardViolet.svg(fit: .cover),
      label: label,
      bgColorIcon: .deepPurple800,
      contentColor: .deepPurple50,
      actions: actions,
      nextIcon: onNext == null
          ? null
          : BerryIconButton.nextPurple(onPressed: onNext),
    );
  }

  factory BerryMediumCard.blue({
    Key? key,
    required String label,
    required Widget icon,
    String? content,
    List<Widget>? actions,
    VoidCallback? onNext,
  }) {
    return BerryMediumCard(
      key: key,
      content: content,
      icon: icon,
      background: Assets.images.bgMediumCardBlue.svg(fit: .cover),
      label: label,
      bgColorIcon: .blue800,
      contentColor: .white0,
      actions: actions,
      nextIcon: onNext == null
          ? null
          : BerryIconButton.nextBlue(onPressed: onNext),
    );
  }
}
