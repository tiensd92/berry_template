import 'package:material_ui/material_ui.dart';

import '../berry_text.dart';

enum BerryCellType { text, widget, action }

class BerryCell<T> {
  final T value;
  final BerryCellType type;
  final String? toolTip;
  final bool bold;
  final int? maxLines;
  final EdgeInsetsGeometry? padding;

  BerryCell({
    required this.value,
    this.type = .text,
    this.toolTip,
    this.bold = false,
    this.padding,
    this.maxLines,
  });

  DataCell getDataCell(BuildContext context) {
    final effectivePadding =
        padding ?? const EdgeInsets.symmetric(vertical: 8.0);

    if (type == .text) {
      Widget cell;
      final contents = value.toString().split('\n');

      if (contents.length == 1) {
        cell = Padding(
          padding: effectivePadding,
          child: Align(
            alignment: Alignment.centerLeft,
            child: bold
                ? BerryText.bodySmRegular(
                    contents.first,
                    color: .textHeading,
                    maxLines: maxLines,
                  )
                : BerryText.captionMedium(
                    contents.first,
                    color: .textHeading,
                    maxLines: maxLines,
                  ),
          ),
        );
      } else {
        cell = Padding(
          padding: effectivePadding,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BerryText.bodySmRegular(
                  contents.first,
                  color: .textHeading,
                  maxLines: maxLines,
                ),
                ...contents
                    .sublist(1)
                    .map(
                      (e) => BerryText.captionMedium(
                        e,
                        color: .textHeading,
                        maxLines: maxLines,
                      ),
                    ),
              ],
            ),
          ),
        );
      }

      if (toolTip?.isNotEmpty == true) {
        cell = Tooltip(
          waitDuration: Duration(milliseconds: 600),
          richMessage: WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: Container(
              padding: EdgeInsets.all(10),
              constraints: const BoxConstraints(maxWidth: 400),
              child: Text(toolTip!),
            ),
          ),
          child: cell,
        );
      }

      return DataCell(cell);
    }

    if (type == .action) {
      return DataCell(
        Padding(
          padding: effectivePadding,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Wrap(spacing: 0, children: (value as List).cast<Widget>()),
          ),
        ),
      );
    }

    if (type == .widget) {
      return DataCell(
        Padding(
          padding: effectivePadding,
          child: Align(alignment: Alignment.centerLeft, child: value as Widget),
        ),
      );
    }

    return DataCell(
      Padding(
        padding: effectivePadding,
        child: Align(
          alignment: Alignment.centerLeft,
          child: BerryText.bodySmRegular(value.toString(), color: .textHeading),
        ),
      ),
    );
  }
}
