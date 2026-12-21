import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import 'berry_icon_button.dart';
import 'berry_text.dart';

class BerryFilter<T> extends StatelessWidget {
  final T? selectedFilter;
  final void Function(T)? onSelected;
  final List<T> values;
  final String Function(T)? labelBuilder;
  final String? tooltip;

  const BerryFilter({
    super.key,
    this.selectedFilter,
    this.onSelected,
    required this.values,
    this.labelBuilder,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<T>(
      initialValue: selectedFilter,
      tooltip: tooltip,
      padding: EdgeInsets.zero,
      menuPadding: EdgeInsets.zero,
      itemBuilder: (_) => values
          .map(
            (filter) => PopupMenuItem<T>(
              padding: EdgeInsets.zero,
              value: filter,
              child: Container(
                color: context.colors?.bgTextboxBG,
                padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                child: Row(
                  children: [
                    BerryText.bodyMdMedium(
                      labelBuilder?.call(filter) ?? '',
                      color: .textHeading,
                    ),
                    if (selectedFilter == filter) ...[
                      Spacer(),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.check,
                        size: 16,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          )
          .toList(),
      onSelected: onSelected,
      icon: BerryIconButton.filter(context: context),
    );
  }
}
