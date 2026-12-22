import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';

class BerryListTile extends StatelessWidget {
  final Widget? leading;
  final Widget title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool selected;
  final EdgeInsetsGeometry? padding;

  const BerryListTile({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.selected = false,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final content = Padding(
      padding:
          padding ??
          const EdgeInsets.symmetric(
            horizontal: BerrySpacing.lg,
            vertical: BerrySpacing.md,
          ),
      child: Row(
        spacing: BerrySpacing.md,
        children: [
          ?leading,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              spacing: 2,
              children: [title, ?subtitle],
            ),
          ),
          ?trailing,
        ],
      ),
    );

    return Material(
      color: selected ? colors.secondaryLight : Colors.transparent,
      child: onTap == null ? content : InkWell(onTap: onTap, child: content),
    );
  }
}
