import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/task_provider.dart';
import '../widgets/priority_badge.dart';
import 'add_task_screen.dart';

class TaskListScreen extends StatelessWidget {
  static const String routeName = '/';

  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final tasks = context.watch<TaskProvider>().tasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Мої завдання'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
      ),
      body: tasks.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.task_alt,
                      size: 64,
                      color: colorScheme.outline,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Поки що немає завдань',
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Натисніть «+», щоб додати перше завдання',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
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
                    onDismissed: (_) {
                      final taskProvider = context.read<TaskProvider>();
                      final messenger = ScaffoldMessenger.of(context);
                      final removedTask = task;
                      final removedIndex = index;

                      taskProvider.removeTask(removedTask.id);
                      messenger.hideCurrentSnackBar();
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(
                            'Завдання «${removedTask.title}» видалено',
                          ),
                          action: SnackBarAction(
                            label: 'Скасувати',
                            onPressed: () {
                              taskProvider.insertTask(
                                removedIndex,
                                removedTask,
                              );
                            },
                          ),
                        ),
                      );
                    },
                    child: Card(
                      margin: EdgeInsets.zero,
                      clipBehavior: Clip.antiAlias,
                      child: CheckboxListTile(
                        controlAffinity: ListTileControlAffinity.leading,
                        value: task.isDone,
                        onChanged: (_) {
                          context.read<TaskProvider>().toggleDone(task.id);
                        },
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
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AddTaskScreen.routeName);
        },
        tooltip: 'Додати завдання',
        child: const Icon(Icons.add),
      ),
    );
  }
}
