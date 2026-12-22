import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import 'berry_text.dart';

class BerryPopupMenuItem<T> {
  final T value;
  final String label;
  final Widget? icon;
  final bool isDestructive;

  const BerryPopupMenuItem({
    required this.value,
    required this.label,
    this.icon,
    this.isDestructive = false,
  });
}

class BerryPopupMenu<T> extends StatelessWidget {
  final List<BerryPopupMenuItem<T>> items;
  final ValueChanged<T> onSelected;
  final Widget? child;
  final String? tooltip;

  const BerryPopupMenu({
    super.key,
    required this.items,
    required this.onSelected,
    this.child,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return PopupMenuButton<T>(
      tooltip: tooltip ?? '',
      color: colors.cardBg,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(BerryRadii.md),
        side: BorderSide(color: colors.border),
      ),
      onSelected: onSelected,
      itemBuilder: (_) => items
          .map(
            (item) => PopupMenuItem<T>(
              value: item.value,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: BerrySpacing.sm,
                children: [
                  if (item.icon != null)
                    IconTheme.merge(
                      data: IconThemeData(
                        size: 18,
                        color: item.isDestructive
                            ? colors.errorFg
                            : colors.textSecondary,
                      ),
                      child: item.icon!,
                    ),
                  Flexible(
                    child: BerryText.bodyMdMedium(
                      item.label,
                      color: item.isDestructive ? .errorFg : .textHeading,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
      child: child,
    );
  }
}
