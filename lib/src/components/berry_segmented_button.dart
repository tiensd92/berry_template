import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import 'berry_text.dart';

class BerrySegment<T> {
  final T value;
  final String label;
  final Widget? icon;

  const BerrySegment({required this.value, required this.label, this.icon});
}

class BerrySegmentedButton<T> extends StatelessWidget {
  final List<BerrySegment<T>> segments;
  final T selected;
  final ValueChanged<T> onChanged;

  const BerrySegmentedButton({
    super.key,
    required this.segments,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      decoration: BoxDecoration(
        color: colors.elevatedBg,
        borderRadius: BorderRadius.circular(BerryRadii.md),
        border: Border.all(color: colors.border),
      ),
      padding: const EdgeInsets.all(2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: segments.map((segment) {
          final isSelected = segment.value == selected;
          final fg = isSelected ? colors.onPrimary : colors.textPrimary;

          return Material(
            color: isSelected ? colors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(BerryRadii.md - 2),
            child: InkWell(
              borderRadius: BorderRadius.circular(BerryRadii.md - 2),
              onTap: () {
                if (!isSelected) {
                  onChanged(segment.value);
                }
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: BerrySpacing.lg,
                  vertical: BerrySpacing.sm,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: BerrySpacing.xs,
                  children: [
                    if (segment.icon != null)
                      IconTheme.merge(
                        data: IconThemeData(color: fg, size: 16),
                        child: segment.icon!,
                      ),
                    BerryText(
                      segment.label,
                      style: BerryTextStyles.bodySmMedium(color: fg),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
