import 'package:material_ui/material_ui.dart';

class BerryTwoColumnLayout extends StatelessWidget {
  static const double _columnWidth = 320;
  static const double _spacing = 20;

  final List<Widget> firstColumn;
  final List<Widget> secondColumn;

  const BerryTwoColumnLayout({
    super.key,
    this.firstColumn = const [],
    this.secondColumn = const [],
  });

  @override
  Widget build(BuildContext context) {
    final hasContent = firstColumn.isNotEmpty || secondColumn.isNotEmpty;
    if (!hasContent) {
      return const SizedBox.shrink();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isSingleColumn = width < (_columnWidth * 2 - 20);

        Widget buildColumn(List<Widget> items) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: _spacing,
            mainAxisSize: MainAxisSize.min,
            children: items
                .map((e) => SizedBox(width: double.infinity, child: e))
                .toList(),
          );
        }

        if (isSingleColumn) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: _spacing,
            mainAxisSize: MainAxisSize.min,
            children: [
              ...secondColumn,
              ...firstColumn,
            ].map((e) => SizedBox(width: double.infinity, child: e)).toList(),
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: _spacing,
          children: [
            Expanded(flex: 2, child: buildColumn(firstColumn)),
            Expanded(flex: 1, child: buildColumn(secondColumn)),
          ],
        );
      },
    );
  }
}
