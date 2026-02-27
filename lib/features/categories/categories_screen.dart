import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskflow/features/tasks/models/task_category.dart';
import 'package:taskflow/features/tasks/task_provider.dart';
import 'package:taskflow/features/tasks/widgets/taskcard.dart';

class CategoriesScreen extends ConsumerStatefulWidget {
  const CategoriesScreen({super.key});

  @override
  ConsumerState<CategoriesScreen> createState() =>
      _CategoriesScreenState();
}

class _CategoriesScreenState
    extends ConsumerState<CategoriesScreen> {
  TaskCategory selectedCategory = TaskCategory.work;

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(taskProvider);

    final categoryTasks = tasks
        .where((task) => task.category == selectedCategory)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Categories"), centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Category Selector
            SizedBox(
              height: 50,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: TaskCategory.values.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final category =
                      TaskCategory.values[index];
                  final isSelected =
                      category == selectedCategory;

                  return ChoiceChip(
                    label: Text(category.label),
                    selected: isSelected,
                    selectedColor:
                        category.color.withOpacity(0.2),
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Task List
            Expanded(
              child: categoryTasks.isEmpty
                  ? const Center(
                      child: Text("No tasks in this category"),
                    )
                  : ListView.builder(
                      itemCount: categoryTasks.length,
                      itemBuilder: (context, index) {
                        final task = categoryTasks[index];

                        return TaskCard(
                          task: task,
                          onTap: () {},
                          onComplete: () {
                            ref
                                .read(taskProvider.notifier)
                                .toggleComplete(task.id);
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}