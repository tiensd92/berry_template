import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import '../utils/utils.dart';
import 'berry_text.dart';

class BerryLineChart extends StatelessWidget {
  final String? label;
  final String? content;
  final Widget? optionBar;
  final bool isChartLoading;
  final String Function(double)? leftTitleBuilder;
  final String Function(double)? bottomTitleBuilder;
  final double? maxX;
  final double? maxY;
  final double? minX;
  final double? minY;
  final double? intervalX;
  final double? intervalY;
  final List<BerryFlSpot> Function()? spotsBuilder;
  final List<String>? Function(int)? tooltipItemsBuilder;
  final BerryColor labelColor;
  final bool showLine;
  final BerryColor lineColor;

  const BerryLineChart({
    super.key,
    this.label,
    this.content,
    this.optionBar,
    this.isChartLoading = false,
    this.leftTitleBuilder,
    this.bottomTitleBuilder,
    this.maxX,
    this.maxY,
    this.minX,
    this.minY,
    this.intervalX,
    this.intervalY,
    this.spotsBuilder,
    this.tooltipItemsBuilder,
    this.labelColor = .textSecondary,
    this.showLine = true,
    this.lineColor = BerryColor.blue500,
  });

  @override
  Widget build(BuildContext context) {
    return Column(children: [_buildHeader(context), _buildChartBody(context)]);
  }

  Widget _buildHeader(BuildContext context) {
    if (label?.isNotEmpty == true ||
        content?.isNotEmpty == true ||
        optionBar != null) {
      final childrenLabels = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (label?.isNotEmpty == true)
            BerryText.mediumH6(label!, color: labelColor),
          if (content?.isNotEmpty == true)
            BerryText.h3Bold(content!, color: .textHeading),
        ],
      );

      return Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: context.isMobileScr
            ? Column(
                spacing: 6,
                crossAxisAlignment: .end,
                children: [
                  Align(alignment: .centerLeft, child: childrenLabels),
                  ?optionBar,
                ],
              )
            : Row(
                children: [
                  Expanded(child: childrenLabels),
                  ?optionBar,
                ],
              ),
      );
    }

    return SizedBox.shrink();
  }

  Widget _buildChartBody(BuildContext context) {
    if (isChartLoading) {
      return SizedBox(
        height: 100,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    final spots = spotsBuilder?.call().map((s) => FlSpot(s.x, s.y)).toList();

    if (spots?.isNotEmpty != true) {
      return Center(
        child: BerryText.h3Bold(
          'Không có dữ liệu lượt xem cho khoảng thời gian này',
          color: labelColor,
        ),
      );
    }

    final double maxY = this.maxY ?? 0;

    return AspectRatio(
      aspectRatio: 8 / 3,
      child: LineChart(
        LineChartData(
          minX: minX,
          maxX: maxX,
          minY: minY,
          maxY: maxY,
          extraLinesData: ExtraLinesData(
            horizontalLines: [
              if (showLine)
                HorizontalLine(
                  y: 0,
                  color: context.colors?.border,
                  strokeWidth: 1,
                ),
              if (showLine)
                HorizontalLine(
                  y: maxY,
                  color: context.colors?.border,
                  strokeWidth: 1,
                ),
            ],
          ),
          gridData: FlGridData(
            show: showLine,
            drawVerticalLine: false,
            horizontalInterval: intervalY,
            getDrawingHorizontalLine: (value) =>
                FlLine(color: context.colors?.border, strokeWidth: 1),
          ),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: leftTitleBuilder != null,
                reservedSize: 46,
                interval: intervalY,
                getTitlesWidget: (value, meta) {
                  return BerryText.regularH6(
                    leftTitleBuilder?.call(value) ?? '',
                    color: .grey600,
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: bottomTitleBuilder != null,
                reservedSize: 38,
                interval: intervalX,
                getTitlesWidget: (value, meta) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: BerryText.regularH6(
                      bottomTitleBuilder?.call(value) ?? '',
                      color: .grey600,
                    ),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineTouchData: LineTouchData(
            handleBuiltInTouches: true,
            getTouchedSpotIndicator:
                (LineChartBarData barData, List<int> spotIndexes) {
                  return spotIndexes.map((spotIndex) {
                    return TouchedSpotIndicatorData(
                      FlLine(
                        color: context
                            .findColor(lineColor)
                            ?.withValues(alpha: 0.5),
                        strokeWidth: 2,
                        dashArray: [4, 4],
                      ),
                      FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) =>
                            FlDotCirclePainter(
                              radius: spot.y > 0 ? 5 : 0,
                              color: context.findColor(lineColor)!,
                              strokeWidth: spot.y > 0 ? 2 : 0,
                              strokeColor: Colors.white,
                            ),
                      ),
                    );
                  }).toList();
                },
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (spot) =>
                  context.colors?.bgTextboxBG ?? Colors.transparent,
              tooltipBorderRadius: BorderRadius.circular(8),
              tooltipPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              tooltipBorder: BorderSide(
                color: context.colors?.border ?? Colors.transparent,
              ),
              getTooltipItems: (touchedSpots) {
                return touchedSpots.map((spot) {
                  final index = spot.x.toInt();
                  final items = tooltipItemsBuilder?.call(index);

                  if (items?.isNotEmpty != true) {
                    return null;
                  }

                  final firstItem = items!.first;

                  return LineTooltipItem(
                    '$firstItem\n',
                    BerryTextStyles.regularH5(
                          color: context.colors?.textSecondary,
                        ) ??
                        TextStyle(),
                    children: items
                        .sublist(1)
                        .map((t) => TextSpan(text: t))
                        .toList(),
                  );
                }).toList();
              },
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots ?? [],
              isCurved: true,
              curveSmoothness: 0.25,
              color: context.findColor(lineColor),
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) =>
                    FlDotCirclePainter(
                      radius: spot.y > 0 ? 4 : 0,
                      color: Colors.white,
                      strokeWidth: spot.y > 0 ? 2.5 : 0,
                      strokeColor: context.findColor(lineColor)!,
                    ),
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    context.findColor(lineColor)!.withValues(alpha: 0.40),
                    context.findColor(lineColor)!.withValues(alpha: 0.35),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BerryFlSpot {
  final double x;
  final double y;

  BerryFlSpot(this.x, this.y);
}
