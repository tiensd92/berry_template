import 'package:material_ui/material_ui.dart';

import '../../berry_theme.dart';
import '../berry_icon.dart';
import '../berry_text.dart';
import 'berry_column.dart';
import 'berry_row.dart';

class BerryDataTable extends StatefulWidget {
  final List<BerryColumn> columns;
  final List<String>? columnsOnMobile;
  final List<List<BerryCell>> rows;
  final bool isLoading;
  final double minWidthToShowRight;
  final BorderRadius borderRadius;
  final String? sortKey;
  final bool? sortAscending;
  final void Function(String sortKey, bool ascending)? onSort;
  final double? dataRowMinHeight;
  final double? dataRowMaxHeight;

  const BerryDataTable({
    super.key,
    required this.columns,
    required this.rows,
    this.columnsOnMobile,
    this.minWidthToShowRight = 900,
    this.borderRadius = BorderRadius.zero,
    this.isLoading = false,
    this.sortKey,
    this.sortAscending,
    this.onSort,
    this.dataRowMinHeight = 48.0,
    this.dataRowMaxHeight = double.infinity,
  });

  @override
  State<BerryDataTable> createState() => _BerryDataTableState();
}

class _BerryDataTableState extends State<BerryDataTable> {
  final ScrollController _horizontalScrollController = ScrollController();

  @override
  void dispose() {
    _horizontalScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isLoading) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTable(context, rows: [], thumbVisibility: false),
          SizedBox(
            height: 120,
            child: Center(child: CircularProgressIndicator()),
          ),
        ],
      );
    }

    if (widget.rows.isEmpty) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTable(context, rows: [], thumbVisibility: false),
          SizedBox(
            height: 120,
            child: Center(child: BerryText.bodyLgRegular('Empty Data')),
          ),
        ],
      );
    }

    return _buildTable(context, rows: widget.rows);
  }

  Widget _buildTable(
    BuildContext context, {
    required List<List<BerryCell>> rows,
    bool? thumbVisibility,
  }) {
    final Map<String, List<BerryCell>> dataMap = {
      for (var i = 0; i < widget.columns.length; i++)
        widget.columns[i].text: rows.map((row) => row[i]).toList(),
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final showRight = constraints.maxWidth >= widget.minWidthToShowRight;
        final columns = showRight || (widget.columnsOnMobile?.isEmpty ?? true)
            ? widget.columns
            : (widget.columns.where(
                (e) => widget.columnsOnMobile?.contains(e.text) == true,
              ));
        final minWidthTable =
            columns
                .map((e) => e.ratioWidth)
                .reduce((total, e) => total + (e <= 10 ? (300 * e) : e)) +
            15 * (columns.length - 1);
        final hasScroll = constraints.maxWidth < minWidthTable;

        final table = DataTable(
          dataRowMinHeight: widget.dataRowMinHeight ?? kMinInteractiveDimension,
          dataRowMaxHeight: widget.dataRowMaxHeight ?? double.infinity,
          border: TableBorder(
            horizontalInside: BorderSide(
              color: context.colors?.border ?? Colors.transparent,
              width: 1,
            ),
            borderRadius: widget.borderRadius,
            bottom: BorderSide(
              color: context.colors?.border ?? Colors.transparent,
              width: 1,
            ),
          ),
          columns: columns.map((c) {
            Widget label = BerryText.bodySmMedium(c.text, color: .textHeading);

            if (c.sortKey != null) {
              final isActive = widget.sortKey == c.sortKey;
              final isAsc = widget.sortAscending ?? true;

              label = InkWell(
                mouseCursor: SystemMouseCursors.click,
                onTap: () {
                  final nextAsc = isActive ? !isAsc : true;
                  widget.onSort?.call(c.sortKey!, nextAsc);
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(child: label),
                    if (isActive) ...[
                      const SizedBox(width: 4),
                      RotatedBox(
                        quarterTurns: isAsc ? 2 : 0,
                        child: BerryIcon.arrowDown(),
                      ),
                    ],
                  ],
                ),
              );
            }

            return DataColumn(
              label: Flexible(child: label),
              columnWidth: c.ratioWidth == 1
                  ? hasScroll
                        ? FixedColumnWidth(300 * c.ratioWidth)
                        : FlexColumnWidth(c.ratioWidth)
                  : FixedColumnWidth(c.ratioWidth),
            );
          }).toList(),
          rows: List.generate(
            rows.length,
            (index) => DataRow(
              cells: columns
                  .map((c) => dataMap[c.text]![index].getDataCell(context))
                  .toList(),
            ),
          ),
        );

        if (hasScroll) {
          final scrollView = SingleChildScrollView(
            controller: _horizontalScrollController,
            scrollDirection: Axis.horizontal,
            child: SizedBox(width: minWidthTable, child: table),
          );

          if (widget.isLoading) {
            return scrollView;
          }

          return Scrollbar(
            controller: _horizontalScrollController,
            thumbVisibility: thumbVisibility,
            trackVisibility: thumbVisibility,
            child: scrollView,
          );
        }

        return table;
      },
    );
  }
}
