import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class WeekChart extends StatelessWidget {
  final List<int> weeklyData;

  const WeekChart({super.key, required this.weeklyData});

  static const List<String> weekDays = [
    'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final todayIndex = DateTime.now().weekday - 1; // Mon = 0

    final maxValue =
        weeklyData.isEmpty ? 0 : weeklyData.reduce((a, b) => a > b ? a : b);

    final maxY = (maxValue + 2).toDouble();

    return AspectRatio(
      aspectRatio: 1.6,
      child: BarChart(
        BarChartData(
          maxY: maxY == 0 ? 5 : maxY,
          alignment: BarChartAlignment.spaceAround,

          // ================= TOOLTIP =================
          barTouchData: BarTouchData(
            enabled: true,
            touchTooltipData: BarTouchTooltipData(
              tooltipBorderRadius: BorderRadius.circular(12),
              tooltipPadding: const EdgeInsets.all(8),
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                return BarTooltipItem(
                  "${weekDays[group.x]} \n",
                  TextStyle(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                  children: [
                    TextSpan(
                      text: "${rod.toY.toInt()} tasks",
                      style: TextStyle(
                        color: theme.colorScheme.onPrimary,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // ================= GRID =================
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 1,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: theme.colorScheme.onSurface.withOpacity(0.08),
                strokeWidth: 1,
              );
            },
          ),

          borderData: FlBorderData(show: false),

          // ================= TITLES =================
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                reservedSize: 32,
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toInt().toString(),
                    style: theme.textTheme.bodySmall,
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index >= 0 && index < weekDays.length) {
                    final isToday = index == todayIndex;

                    return Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        weekDays[index],
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight:
                              isToday ? FontWeight.bold : FontWeight.normal,
                          color: isToday
                              ? theme.colorScheme.primary
                              : null,
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
          ),

          // ================= BARS =================
          barGroups: List.generate(weeklyData.length, (index) {
            final isToday = index == todayIndex;

            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: weeklyData[index].toDouble(),
                  width: 20,
                  borderRadius: BorderRadius.circular(10),

                  // Gradient bar
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: isToday
                        ? [
                            theme.colorScheme.primary,
                            theme.colorScheme.primary.withOpacity(0.7),
                          ]
                        : [
                            theme.colorScheme.secondary,
                            theme.colorScheme.secondary.withOpacity(0.6),
                          ],
                  ),

                  // Background track
                  backDrawRodData: BackgroundBarChartRodData(
                    show: true,
                    toY: maxY == 0 ? 5 : maxY,
                    color: theme.colorScheme.onSurface.withOpacity(0.05),
                  ),
                ),
              ],
            );
          }),
        ),

        swapAnimationDuration: const Duration(milliseconds: 600),
        swapAnimationCurve: Curves.easeInOutCubic,
      ),
    );
  }
}