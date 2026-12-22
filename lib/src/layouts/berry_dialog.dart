import 'package:material_ui/material_ui.dart';

class BerryDateRange {
  final DateTime start;
  final DateTime end;

  const BerryDateRange({required this.start, required this.end});
}

abstract final class BerryDialog {
  static Future<T?> show<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: builder,
    );
  }

  static Future<BerryDateRange?> showDateRangePicker(
    BuildContext context, {
    required DateTime firstDate,
    required DateTime lastDate,
    BerryDateRange? initialDateRange,
  }) async {
    final picked = await showDateRangePickerMaterial(
      context: context,
      firstDate: firstDate,
      lastDate: lastDate,
      initialDateRange: initialDateRange == null
          ? null
          : DateTimeRange(
              start: initialDateRange.start,
              end: initialDateRange.end,
            ),
    );
    if (picked == null) return null;
    return BerryDateRange(start: picked.start, end: picked.end);
  }
}

Future<DateTimeRange?> showDateRangePickerMaterial({
  required BuildContext context,
  required DateTime firstDate,
  required DateTime lastDate,
  DateTimeRange? initialDateRange,
}) {
  return showDateRangePicker(
    context: context,
    firstDate: firstDate,
    lastDate: lastDate,
    initialDateRange: initialDateRange,
  );
}
