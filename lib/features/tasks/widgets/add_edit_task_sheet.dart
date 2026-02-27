import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskflow/features/tasks/models/task_category.dart';
import 'package:taskflow/features/tasks/task_provider.dart';
import 'package:taskflow/features/tasks/models/taskmodel.dart';

class AddEditTaskSheet extends ConsumerStatefulWidget {
  final Task? task;

  const AddEditTaskSheet({super.key, this.task});

  @override
  ConsumerState<AddEditTaskSheet> createState() => _AddEditTaskSheetState();
}

class _AddEditTaskSheetState extends ConsumerState<AddEditTaskSheet> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TaskCategory _category;
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  int _priority = 2;

  @override
  void initState() {
    super.initState();

    _category = widget.task?.category ?? TaskCategory.work;

    _titleController = TextEditingController(text: widget.task?.title ?? '');

    _descriptionController = TextEditingController(
      text: widget.task?.description ?? '',
    );

    _selectedDate = widget.task?.dueDate ?? DateTime.now().add(const Duration(days: 1));

    _priority = widget.task?.priority ?? 2;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    widget.task == null ? "Add New Task" : "Edit Task",
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                DropdownButtonFormField<TaskCategory>(
                  value: _category,
                  decoration: const InputDecoration(
                    labelText: "Category",
                  ),
                  items: TaskCategory.values
                      .map(
                        (category) => DropdownMenuItem(
                          value: category,
                          child: Text(category.label),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _category = value!;
                    });
                  },
                ),

                SizedBox(height: 10,),

                // Title
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: "Task Title",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? "Title is required"
                      : null,
                ),
                const SizedBox(height: 16),

                // Description
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: "Description",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),

                // Due Date
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.calendar_today),
                  title: Text(
                    "Due Date: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}",
                  ),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _selectedDate,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      setState(() => _selectedDate = picked);
                    }
                  },
                ),
                const SizedBox(height: 16),

                // Priority Selector
                Text("Priority", style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _priorityChip("High", 1, Colors.red),
                    const SizedBox(width: 8),
                    _priorityChip("Medium", 2, Colors.orange),
                    const SizedBox(width: 8),
                    _priorityChip("Low", 3, Colors.green),
                  ],
                ),

                const SizedBox(height: 32),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _submit,
                    child: Text(
                      widget.task == null ? "Create Task" : "Update Task",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _priorityChip(String label, int value, Color color) {
    final isSelected = _priority == value;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => setState(() => _priority = value),
      selectedColor: color.withOpacity(0.2),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    if (widget.task == null) {
      final newTask = Task.create(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        dueDate: _selectedDate,
        priority: _priority,
        category: _category,
      );

      ref.read(taskProvider.notifier).addTask(newTask);
    } else {
      final updatedTask = widget.task!.copyWith(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        dueDate: _selectedDate,
        priority: _priority,
        category: _category,
      );

      ref.read(taskProvider.notifier).updateTask(updatedTask);
    }

    Navigator.pop(context);
  }
}
