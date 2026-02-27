import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskflow/features/tasks/task_provider.dart';
import 'package:taskflow/features/tasks/models/taskmodel.dart';
import 'package:taskflow/features/tasks/widgets/add_edit_task_sheet.dart';
import 'package:taskflow/features/tasks/widgets/taskcard.dart';

class TasksScreen extends ConsumerStatefulWidget {
  const TasksScreen({super.key});

  @override
  ConsumerState<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends ConsumerState<TasksScreen> {
  String selectedTab = "All";
  final List<String> tabs = ["All", "Completed", "Pending", "Overdue"];

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(taskProvider);
    final now = DateTime.now();

    List<Task> filteredTasks = tasks;

    switch (selectedTab) {
      case "Completed":
        filteredTasks = tasks.where((t) => t.isCompleted).toList();
        break;
      case "Pending":
        filteredTasks = tasks
            .where((t) => !t.isCompleted && t.dueDate.isAfter(now))
            .toList();
        break;
      case "Overdue":
        filteredTasks = tasks
            .where((t) => !t.isCompleted && t.dueDate.isBefore(now))
            .toList();
        break;
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Tasks"), centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Tabs
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: tabs.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final tab = tabs[index];
                  final isSelected = tab == selectedTab;

                  return GestureDetector(
                    onTap: () => setState(() => selectedTab = tab),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Theme.of(context).colorScheme.primaryContainer
                            : Theme.of(context).colorScheme.surfaceVariant,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        tab,
                        style: TextStyle(
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Task List
            Expanded(
              child: filteredTasks.isEmpty
                  ? const Center(child: Text("No tasks found"))
                  : ListView.builder(
                      itemCount: filteredTasks.length,
                      itemBuilder: (context, index) {
                        final task = filteredTasks[index];

                        return Dismissible(
                          key: ValueKey(task.id),
                          background: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),
                          onDismissed: (_) {
                            ref.read(taskProvider.notifier).deleteTask(task.id);
                          },
                          child: TaskCard(
                            task: task,
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(24),
                                  ),
                                ),
                                builder: (_) => AddEditTaskSheet(task: task),
                              );
                            },
                            onComplete: () {
                              ref
                                  .read(taskProvider.notifier)
                                  .toggleComplete(task.id);
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            builder: (_) => const AddEditTaskSheet(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
