import '../berry_theme.dart';
import 'package:material_ui/material_ui.dart';

import '../components/components.dart';

class BerryFormDialog<T> extends StatelessWidget {
  final String title;
  final String? description;
  final Widget? content;
  final double? width;
  final int? maxLines;
  final List<Widget> Function(BuildContext)? actions;

  const BerryFormDialog({
    super.key,
    required this.title,
    this.content,
    this.description,
    this.actions,
    this.width,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      insetPadding: EdgeInsets.all(40),
      backgroundColor: context.colors?.bgBackground,
      title: BerryText(
        title,
        style: BerryTextStyles.bodyLgMedium(color: context.colors?.textHeading),
      ),
      content: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 24,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (description?.isNotEmpty == true)
              BerryText.bodyLgRegular(
                description!,
                color: .textCaption,
                maxLines: maxLines,
              ),
            ?content,
          ],
        ),
      ),
      actions: actions?.call(context),
    );
  }

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    String? description,
    Widget? content,
    String? okActionText,
    int? maxLines,
    void Function(BuildContext)? okAction,
  }) {
    return showDialog<T>(
      context: context,
      builder: (context) => BerryFormDialog(
        title: title,
        width: 420,
        maxLines: maxLines,
        description: description,
        content: content,
        actions: (context) => [
          BerryButton.text(
            backgroundColor: .danger300,
            onPressed: () => Navigator.of(context).pop(),
            child: BerryText(
              'Cancel',
              color: .danger300,
              style: BerryTextStyles.bodyMdMedium(),
            ),
          ),
          BerryButton.filled(
            backgroundColor: .blue500,
            onPressed: () => okAction?.call(context),
            child: BerryText(
              okActionText ?? 'Ok',
              color: .white0,
              style: BerryTextStyles.bodyMdMedium(),
            ),
          ),
        ],
      ),
    );
  }

  static Future<T?> showContent<T>(
    BuildContext context, {
    required String title,
    String? description,
    Widget? content,
    int? maxLines,
  }) {
    return showDialog<T>(
      context: context,
      builder: (context) => BerryFormDialog(
        title: title,
        width: 420,
        maxLines: maxLines,
        description: description,
        content: content,
      ),
    );
  }
}
