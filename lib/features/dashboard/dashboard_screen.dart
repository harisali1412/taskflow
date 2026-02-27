import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskflow/features/tasks/models/task_category.dart';
import 'package:taskflow/features/tasks/task_provider.dart';
import 'package:taskflow/features/tasks/models/taskmodel.dart';
import 'widgets/stat_card.dart';
import 'widgets/week_chart.dart';
import 'package:fl_chart/fl_chart.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(taskProvider);
    final now = DateTime.now();

    final total = tasks.length;
    final completed = tasks.where((t) => t.isCompleted).length;
    final pending = tasks.where((t) => !t.isCompleted).length;
    final overdue = tasks
        .where((t) => !t.isCompleted && t.dueDate.isBefore(now))
        .length;

    // Weekly completed tasks data
    final weeklyData = _generateWeeklyData(tasks);

    return LayoutBuilder(
      builder: (context, constraints) {
        int cardsPerRow;
        if (constraints.maxWidth < 600) {
          cardsPerRow = 1;
        } else if (constraints.maxWidth < 900) {
          cardsPerRow = 2;
        } else if (constraints.maxWidth < 1200) {
          cardsPerRow = 3;
        } else {
          cardsPerRow = 4;
        }

        final cards = [
          StatCard(
            title: "Total Tasks",
            value: total.toString(),
            color: Colors.indigo,
            icon: Icons.list_alt_outlined,
          ),
          StatCard(
            title: "Completed",
            value: completed.toString(),
            color: Colors.green,
            icon: Icons.check_circle_outline,
          ),
          StatCard(
            title: "Pending",
            value: pending.toString(),
            color: Colors.orange,
            icon: Icons.pending_outlined,
          ),
          StatCard(
            title: "Overdue",
            value: overdue.toString(),
            color: Colors.red,
            icon: Icons.warning_amber_outlined,
          ),
        ];

        List<Widget> cardRows = [];
        for (int i = 0; i < cards.length; i += cardsPerRow) {
          final rowCards = cards
              .sublist(
                i,
                i + cardsPerRow > cards.length ? cards.length : i + cardsPerRow,
              )
              .map(
                (card) => Flexible(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: card,
                  ),
                ),
              )
              .toList();

          cardRows.add(
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: rowCards,
            ),
          );
        }

        return Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 10, top: 20),
                  child: Center(
                    child: Text(
                      "Good Morning 👋",
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                ...cardRows.map(
                  (row) => Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: row,
                  ),
                ),

                const SizedBox(height: 32),

                const SizedBox(height: 24),

                Text(
                  "Category Analytics",
                  style: Theme.of(context).textTheme.titleLarge,
                ),

                const SizedBox(height: 16),

                _buildCategoryPieChart(tasks),

                Text(
                  "Weekly Completed Tasks",
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                Container(
                  width: double.infinity,
                  height: 250,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: WeekChart(weeklyData: weeklyData),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<int> _generateWeeklyData(List<Task> tasks) {
    final now = DateTime.now();
    final List<int> data = List.filled(7, 0);

    for (final task in tasks) {
      if (!task.isCompleted) continue;

      final difference = now.difference(task.dueDate).inDays;

      if (difference >= 0 && difference < 7) {
        final index = 6 - difference;
        data[index]++;
      }
    }

    return data;
  }

  Widget _buildCategoryPieChart(List tasks) {
    final categoryData = {
      for (var category in TaskCategory.values)
        category: tasks.where((t) => t.category == category).length,
    };

    final total = tasks.length;

    if (total == 0) {
      return const Center(child: Text("No data available"));
    }

    return SizedBox(
      height: 250,
      child: PieChart(
        PieChartData(
          sectionsSpace: 2,
          centerSpaceRadius: 40,
          sections: categoryData.entries
              .where((e) => e.value > 0)
              .map(
                (entry) => PieChartSectionData(
                  color: entry.key.color,
                  value: entry.value.toDouble(),
                  title: "${((entry.value / total) * 100).toStringAsFixed(0)}%",
                  radius: 70,
                  titleStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
