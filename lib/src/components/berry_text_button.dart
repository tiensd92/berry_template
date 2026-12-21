import 'package:material_ui/material_ui.dart';

class BerryTextButton extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final VoidCallback? onPressed;
  final int? maxlines;

  const BerryTextButton(
    this.text, {
    super.key,
    this.style,
    this.onPressed,
    this.maxlines,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: ButtonStyle(
        textStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.focused) ||
              states.contains(WidgetState.hovered)) {
            return style?.copyWith(decoration: TextDecoration.underline);
          }
          return style;
        }),
        overlayColor: WidgetStatePropertyAll(Colors.transparent),
        padding: WidgetStatePropertyAll(EdgeInsets.zero),
        //tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(text, maxLines: maxlines, overflow: .ellipsis, style: style),
    );
  }
}
