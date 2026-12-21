import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import 'berry_icon_button.dart';
import 'berry_text.dart';

class BerryChip extends StatelessWidget {
  final String text;
  final BerryColor color;
  final BerryColor textColor;
  final VoidCallback? onTap;
  final bool border;
  final VoidCallback? onClose;
  final EdgeInsets padding;

  const BerryChip(
    this.text, {
    super.key,
    this.color = .successA50,
    this.textColor = .successA700,
    this.onTap,
    this.border = false,
    this.onClose,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = context.findColor(color);
    final fgColor = context.findColor(textColor);
    final borderRadius = BorderRadius.circular(200);

    Widget content = Padding(
      padding: padding,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          BerryText(text, style: BerryTextStyles.bodySmMedium(color: fgColor)),
          if (onClose != null)
            BerryIconButton.close(
              color: context.findColor(textColor),
              onPressed: onClose,
            ),
        ],
      ),
    );

    if (onTap != null) {
      content = Material(
        color: bgColor,
        //borderRadius: borderRadius,
        shape: border && fgColor != null
            ? StadiumBorder(side: BorderSide(color: fgColor))
            : CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          hoverColor: (fgColor ?? Colors.black).withValues(alpha: 0.2),
          splashColor: (fgColor ?? Colors.black).withValues(alpha: 0.2),
          highlightColor: (fgColor ?? Colors.black).withValues(alpha: 0.2),
          child: content,
        ),
      );
    } else {
      content = Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: borderRadius,
          border: border && fgColor != null ? Border.all(color: fgColor) : null,
        ),
        child: content,
      );
    }

    return content;
  }
}
