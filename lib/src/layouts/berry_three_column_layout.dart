import 'package:material_ui/material_ui.dart';

class BerryThreeColumnLayout extends StatelessWidget {
  static const double _columnWidth = 320;
  static const double _spacing = 20;

  final List<Widget> firstColumn;
  final List<Widget> secondColumn;
  final List<Widget> thirdColumn;

  const BerryThreeColumnLayout({
    super.key,
    this.firstColumn = const [],
    this.secondColumn = const [],
    this.thirdColumn = const [],
  });

  @override
  Widget build(BuildContext context) {
    final hasContent =
        firstColumn.isNotEmpty ||
        secondColumn.isNotEmpty ||
        thirdColumn.isNotEmpty;
    if (!hasContent) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final numberColumns = _calculateColumns(width);

        Widget buildColumn(List<Widget> items) {
          return Column(
            spacing: _spacing,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: items
                .map((e) => SizedBox(width: double.infinity, child: e))
                .toList(),
          );
        }

        // >= 3 Cột: Hiển thị 3 cột ngang
        if (numberColumns >= 3) {
          return Row(
            spacing: _spacing,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Row(
                  spacing: _spacing,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: buildColumn(firstColumn)),
                    Expanded(child: buildColumn(secondColumn)),
                  ],
                ),
              ),
              Expanded(flex: 1, child: buildColumn(thirdColumn)),
            ],
          );
        }

        // 2 Cột: firstColumn & secondColumn cạnh nhau, thirdColumn chia đều 2 cột ở dưới
        if (numberColumns == 2) {
          Widget buildThirdColumnGrid() {
            if (thirdColumn.isEmpty) return const SizedBox.shrink();

            final rows = <Widget>[];
            for (var i = 0; i < thirdColumn.length; i += 2) {
              final first = thirdColumn[i];
              final hasSecond = i + 1 < thirdColumn.length;
              final second = hasSecond ? thirdColumn[i + 1] : null;

              rows.add(
                Row(
                  spacing: _spacing,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SizedBox(width: double.infinity, child: first),
                    ),
                    Expanded(
                      child: second != null
                          ? SizedBox(width: double.infinity, child: second)
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              );
            }

            return Column(
              spacing: _spacing,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: rows,
            );
          }

          return Column(
            spacing: _spacing,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                spacing: _spacing,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: buildColumn(firstColumn)),
                  Expanded(child: buildColumn(secondColumn)),
                ],
              ),
              if (thirdColumn.isNotEmpty) buildThirdColumnGrid(),
            ],
          );
        }

        // 1 Cột: Xếp dọc tất cả
        return Column(
          spacing: _spacing,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            ...firstColumn,
            ...secondColumn,
            ...thirdColumn,
          ].map((e) => SizedBox(width: double.infinity, child: e)).toList(),
        );
      },
    );
  }

  int _calculateColumns(double screenWidth) {
    int columns = (screenWidth + _spacing) ~/ (_columnWidth + _spacing);
    return columns > 0 ? columns : 1;
  }
}
