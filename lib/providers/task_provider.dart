import 'package:flutter/foundation.dart';

import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];
  int _nextId = 0;

  List<Task> get tasks => List.unmodifiable(_tasks);

  bool hasTitle(String title) {
    final normalizedTitle = title.trim().toLowerCase();
    if (normalizedTitle.isEmpty) {
      return false;
    }

    return _tasks.any(
      (task) => task.title.trim().toLowerCase() == normalizedTitle,
    );
  }

  void addTask(String title, String priority) {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      return;
    }

    final normalizedPriority = switch (priority) {
      Task.priorityLow || Task.priorityMedium || Task.priorityHigh => priority,
      _ => Task.priorityMedium,
    };

    final id = '${DateTime.now().microsecondsSinceEpoch}_${_nextId++}';
    _tasks.add(
      Task(
        id: id,
        title: trimmedTitle,
        priority: normalizedPriority,
      ),
    );
    notifyListeners();
  }

  void toggleDone(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index == -1) {
      return;
    }

    final task = _tasks[index];
    _tasks[index] = task.copyWith(isDone: !task.isDone);
    notifyListeners();
  }

  void removeTask(String id) {
    final initialLength = _tasks.length;
    _tasks.removeWhere((task) => task.id == id);
    if (_tasks.length != initialLength) {
      notifyListeners();
    }
  }

  void insertTask(int index, Task task) {
    if (_tasks.any((item) => item.id == task.id)) {
      return;
    }

    final safeIndex = index.clamp(0, _tasks.length);
    _tasks.insert(safeIndex, task);
    notifyListeners();
  }
}
