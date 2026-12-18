import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/task.dart';
import '../providers/task_provider.dart';
import '../widgets/priority_badge.dart';

class AddTaskScreen extends StatefulWidget {
  static const String routeName = '/add';

  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController _titleController = TextEditingController();
  String _selectedPriority = Task.priorityMedium;
  String? _errorText;

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _saveTask() {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      setState(() {
        _errorText = 'Введіть назву завдання';
      });
      return;
    }

    final taskProvider = context.read<TaskProvider>();
    if (taskProvider.hasTitle(title)) {
      setState(() {
        _errorText = 'Таке завдання вже є';
      });
      return;
    }

    taskProvider.addTask(title, _selectedPriority);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Нове завдання'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              autofocus: true,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                labelText: 'Назва завдання',
                hintText: 'Наприклад: Підготувати звіт з ЛР9',
                errorText: _errorText,
                border: const OutlineInputBorder(),
              ),
              onChanged: (_) {
                if (_errorText != null) {
                  setState(() {
                    _errorText = null;
                  });
                }
              },
              onSubmitted: (_) => _saveTask(),
            ),
            const SizedBox(height: 16),
            InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Пріоритет',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedPriority,
                  isExpanded: true,
                  items: PriorityBadge.values
                      .map(
                        (priority) => DropdownMenuItem<String>(
                          value: priority,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: PriorityBadge(priority: priority),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedPriority = value;
                      });
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saveTask,
              child: const Text('Зберегти'),
            ),
          ],
        ),
      ),
    );
  }
}
