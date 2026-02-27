import 'package:flutter_riverpod/legacy.dart';
import 'package:taskflow/features/tasks/models/task_category.dart';
import 'package:taskflow/features/tasks/models/taskmodel.dart';

final taskProvider = StateNotifierProvider<TaskNotifier, List<Task>>((ref) {
  return TaskNotifier();
});

final selectedCategoryProvider =
    StateProvider<TaskCategory?>((ref) => null);

class TaskNotifier extends StateNotifier<List<Task>> {
  TaskNotifier() : super([]);

  void addTask(Task task) {
    state = [...state, task];
  }

  void toggleComplete(String id) {
    state = state
        .map((task) => task.id == id
            ? task.copyWith(isCompleted: !task.isCompleted)
            : task)
        .toList();
  }

  void updateTask(Task updatedTask) {
    state = state
        .map((task) =>
            task.id == updatedTask.id ? updatedTask : task)
        .toList();
  }

  void deleteTask(String id) {
    state = state.where((task) => task.id != id).toList();
  }
}