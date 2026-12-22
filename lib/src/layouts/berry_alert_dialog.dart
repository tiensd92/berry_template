import '../berry_theme.dart';
import 'package:material_ui/material_ui.dart';

import '../components/components.dart';

class BerryAlertDialog<T> extends StatelessWidget {
  final String title;
  final Widget content;
  final List<Widget> Function(BuildContext)? actions;

  const BerryAlertDialog({
    super.key,
    required this.title,
    required this.content,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      insetPadding: EdgeInsets.all(40),
      backgroundColor: context.colors.cardBg,
      title: BerryText(
        title,
        style: BerryTextStyles.bodyLgMedium(color: context.colors.textHeading),
      ),
      content: content,
      actions: actions?.call(context),
    );
  }

  static Future<bool?> showClearConfirm(
    BuildContext context, {
    required String title,
    required String content,
    String? clearAction,
    BerryColor confirmColor = BerryColor.primary,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => BerryAlertDialog(
        title: title,
        content: Text(
          content,
          style: BerryTextStyles.bodyMdRegular(
            color: context.colors.textPrimary,
          ),
        ),
        actions: (context) => [
          BerryButton.text(
            backgroundColor: .errorFg,
            onPressed: () => Navigator.of(context).pop(false),
            child: BerryText(
              'Cancel',
              color: .errorFg,
              style: BerryTextStyles.bodyMdMedium(),
            ),
          ),
          BerryButton.filled(
            backgroundColor: confirmColor,
            onPressed: () => Navigator.of(context).pop(true),
            child: BerryText(
              clearAction ?? 'Clear',
              color: .white,
              style: BerryTextStyles.bodyMdMedium(),
            ),
          ),
        ],
      ),
    );
  }
}
