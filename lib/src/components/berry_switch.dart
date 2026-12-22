import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import 'berry_text.dart';

class BerrySwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;
  final String? subtitle;
  final BerryColor? activeColor;

  const BerrySwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.label,
    this.subtitle,
    this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    final resolvedActive = activeColor == null
        ? context.colors.primary
        : context.findColor(activeColor!);

    final toggle = Switch(
      value: value,
      activeTrackColor: resolvedActive,
      onChanged: onChanged,
    );

    if (label == null && subtitle == null) {
      return toggle;
    }

    return InkWell(
      borderRadius: BorderRadius.circular(BerryRadii.md),
      onTap: onChanged == null ? null : () => onChanged!(!value),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: BerrySpacing.sm,
        children: [
          toggle,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (label != null)
                BerryText.bodyMdMedium(
                  label!,
                  color: onChanged == null ? .textCaption : .textHeading,
                ),
              if (subtitle != null)
                BerryText.captionMedium(
                  subtitle!,
                  color: value ? .primary : .textSecondary,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
