import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import 'priority_badge.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDismissed,
  });

  final Task task;
  final ValueChanged<bool?> onToggle;
  final VoidCallback onDismissed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Dismissible(
        key: ValueKey(task.id),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: colorScheme.errorContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.delete_outline,
            color: colorScheme.onErrorContainer,
          ),
        ),
        onDismissed: (_) => onDismissed(),
        child: Card(
          margin: EdgeInsets.zero,
          clipBehavior: Clip.antiAlias,
          child: CheckboxListTile(
            controlAffinity: ListTileControlAffinity.leading,
            value: task.isDone,
            onChanged: onToggle,
            title: Text(
              task.title,
              style: task.isDone
                  ? TextStyle(
                      decoration: TextDecoration.lineThrough,
                      color: colorScheme.onSurfaceVariant,
                    )
                  : null,
            ),
            secondary: PriorityBadge(priority: task.priority),
          ),
        ),
      ),
    );
  }
}
