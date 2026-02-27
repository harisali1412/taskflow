import 'package:flutter/material.dart';

enum TaskCategory {
  work,
  personal,
  study,
  shopping,
  health,
}

extension TaskCategoryX on TaskCategory {
  String get label {
    switch (this) {
      case TaskCategory.work:
        return "Work";
      case TaskCategory.personal:
        return "Personal";
      case TaskCategory.study:
        return "Study";
      case TaskCategory.shopping:
        return "Shopping";
      case TaskCategory.health:
        return "Health";
    }
  }

  Color get color {
    switch (this) {
      case TaskCategory.work:
        return Colors.blue;
      case TaskCategory.personal:
        return Colors.orange;
      case TaskCategory.study:
        return Colors.purple;
      case TaskCategory.shopping:
        return Colors.green;
      case TaskCategory.health:
        return Colors.red;
    }
  }
}