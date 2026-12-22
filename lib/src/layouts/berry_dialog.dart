import 'package:material_ui/material_ui.dart' as mui;
import 'package:flutter/widgets.dart';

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
    return mui.showDialog<T>(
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
    final picked = await mui.showDateRangePicker(
      context: context,
      firstDate: firstDate,
      lastDate: lastDate,
      initialDateRange: initialDateRange == null
          ? null
          : mui.DateTimeRange(
              start: initialDateRange.start,
              end: initialDateRange.end,
            ),
    );
    if (picked == null) return null;
    return BerryDateRange(start: picked.start, end: picked.end);
  }
}
