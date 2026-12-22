import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import '../resources/resources.dart';
import 'berry_text.dart';

class BerryCheckBox extends StatelessWidget {
  final bool value;
  final String? text;
  final ValueChanged<bool>? onChanged;

  const BerryCheckBox({
    super.key,
    this.value = false,
    this.text,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onChanged == null ? null : () => onChanged?.call(!value),
      child: Row(
        spacing: 12,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 25,
            height: 25,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: context.findColor(.primaryLight),
              borderRadius: BorderRadius.circular(6),
            ),
            child: value ? Assets.icons.checked.svg() : null,
          ),
          if (text?.isNotEmpty == true)
            BerryText(
              text!,
              style: BerryTextStyles.bodyMdMedium(
                color: context.findColor(
                  onChanged == null ? .textCaption : .textHeading,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
