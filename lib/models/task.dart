class Task {
  static const String priorityLow = 'low';
  static const String priorityMedium = 'medium';
  static const String priorityHigh = 'high';

  const Task({
    required this.id,
    required this.title,
    required this.priority,
    this.isDone = false,
  });

  final String id;
  final String title;

  /// Значення: 'low', 'medium' або 'high'.
  final String priority;

  final bool isDone;

  Task copyWith({
    String? id,
    String? title,
    String? priority,
    bool? isDone,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      priority: priority ?? this.priority,
      isDone: isDone ?? this.isDone,
    );
  }
}
