import 'package:material_ui/material_ui.dart';

import '../models/task.dart';

class PriorityBadge extends StatelessWidget {
  const PriorityBadge({
    super.key,
    required this.priority,
  });

  final String priority;

  static const List<String> values = [
    Task.priorityLow,
    Task.priorityMedium,
    Task.priorityHigh,
  ];

  static ({String label, Color backgroundColor, Color foregroundColor})
  styleFor(String priority) {
    return switch (priority) {
      Task.priorityLow => (
        label: 'Низький',
        backgroundColor: const Color(0xFFE8F5E9),
        foregroundColor: const Color(0xFF1B5E20),
      ),
      Task.priorityHigh => (
        label: 'Високий',
        backgroundColor: const Color(0xFFFFEBEE),
        foregroundColor: const Color(0xFFB71C1C),
      ),
      _ => (
        label: 'Середній',
        backgroundColor: const Color(0xFFFFF3E0),
        foregroundColor: const Color(0xFFE65100),
      ),
    };
  }

  static String labelFor(String priority) => styleFor(priority).label;

  @override
  Widget build(BuildContext context) {
    final style = styleFor(priority);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: style.backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        style.label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: style.foregroundColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
