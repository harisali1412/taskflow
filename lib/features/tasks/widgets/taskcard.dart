import 'package:flutter/material.dart';
import 'package:taskflow/features/tasks/models/taskmodel.dart';
import 'package:taskflow/features/tasks/models/task_category.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onTap;
  final VoidCallback onComplete;

  const TaskCard({
    super.key,
    required this.task,
    required this.onTap,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isOverdue =
        !task.isCompleted && task.dueDate.isBefore(DateTime.now());

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Completion Checkbox
              Checkbox(
                value: task.isCompleted,
                onChanged: (_) => onComplete(),
              ),

              const SizedBox(width: 8),

              // Main Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      task.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),

                    if (task.description.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        task.description,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        // Category Badge
                        _categoryBadge(task.category),

                        const SizedBox(width: 8),

                        // Priority Badge
                        _priorityBadge(task.priority),

                        const Spacer(),

                        // Due Date
                        Text(
                          "${task.dueDate.day}/${task.dueDate.month}/${task.dueDate.year}",
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: isOverdue
                                ? Colors.red
                                : theme.colorScheme.onSurfaceVariant,
                            fontWeight:
                                isOverdue ? FontWeight.bold : null,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _categoryBadge(TaskCategory category) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: category.color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        category.label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: category.color,
        ),
      ),
    );
  }

  Widget _priorityBadge(int priority) {
    late String label;
    late Color color;

    switch (priority) {
      case 1:
        label = "High";
        color = Colors.red;
        break;
      case 2:
        label = "Medium";
        color = Colors.orange;
        break;
      case 3:
        label = "Low";
        color = Colors.green;
        break;
      default:
        label = "Medium";
        color = Colors.orange;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }
}