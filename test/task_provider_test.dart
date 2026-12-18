import 'package:flutter_test/flutter_test.dart';
import 'package:task_list_app/models/task.dart';
import 'package:task_list_app/providers/task_provider.dart';

void main() {
  group('TaskProvider', () {
    late TaskProvider provider;
    late int notifyCount;

    setUp(() {
      provider = TaskProvider();
      notifyCount = 0;
      provider.addListener(() => notifyCount++);
    });

    test('починає з порожнього списку завдань', () {
      expect(provider.tasks, isEmpty);
    });

    test('addTask додає завдання з обрізаною назвою, унікальними id та сповіщає слухачів', () {
      provider.addTask('  Купити молоко  ', Task.priorityHigh);
      provider.addTask('Зробити ЛР9', Task.priorityLow);

      expect(provider.tasks, hasLength(2));
      expect(provider.tasks[0].title, 'Купити молоко');
      expect(provider.tasks[0].priority, Task.priorityHigh);
      expect(provider.tasks[0].isDone, isFalse);
      expect(provider.tasks[1].title, 'Зробити ЛР9');
      expect(provider.tasks[1].priority, Task.priorityLow);
      expect(provider.tasks[0].id, isNot(equals(provider.tasks[1].id)));
      expect(notifyCount, 2);
    });

    test('addTask ігнорує порожню назву або лише пробіли', () {
      provider.addTask('', Task.priorityMedium);
      provider.addTask('   ', Task.priorityHigh);

      expect(provider.tasks, isEmpty);
      expect(notifyCount, 0);
    });

    test('addTask нормалізує невідомий пріоритет до medium', () {
      provider.addTask('Перевірити', 'unknown');

      expect(provider.tasks.single.priority, Task.priorityMedium);
    });

    test('toggleDone перемикає isDone і ігнорує неіснуючий id', () {
      provider.addTask('Завдання 1', Task.priorityLow);
      final id = provider.tasks.single.id;
      notifyCount = 0;

      provider.toggleDone(id);
      expect(provider.tasks.single.isDone, isTrue);
      expect(notifyCount, 1);

      provider.toggleDone(id);
      expect(provider.tasks.single.isDone, isFalse);
      expect(notifyCount, 2);

      provider.toggleDone('missing-id');
      expect(notifyCount, 2);
    });

    test('removeTask видаляє завдання за id і не сповіщає, якщо id не знайдено', () {
      provider.addTask('Перше', Task.priorityLow);
      provider.addTask('Друге', Task.priorityHigh);
      final firstId = provider.tasks[0].id;
      notifyCount = 0;

      provider.removeTask('missing-id');
      expect(provider.tasks, hasLength(2));
      expect(notifyCount, 0);

      provider.removeTask(firstId);
      expect(provider.tasks, hasLength(1));
      expect(provider.tasks.single.title, 'Друге');
      expect(notifyCount, 1);
    });

    test('insertTask повертає завдання на точну позицію', () {
      provider.addTask('Перше', Task.priorityLow);
      provider.addTask('Друге', Task.priorityMedium);
      provider.addTask('Третє', Task.priorityHigh);

      final removed = provider.tasks[1];
      provider.removeTask(removed.id);
      notifyCount = 0;

      provider.insertTask(1, removed);
      expect(
        provider.tasks.map((task) => task.title).toList(),
        ['Перше', 'Друге', 'Третє'],
      );
      expect(notifyCount, 1);
    });

    test('insertTask обмежує індекс межами списку та уникає дублікатів за id', () {
      provider.addTask('Перше', Task.priorityLow);
      final existing = provider.tasks.single;
      notifyCount = 0;

      provider.insertTask(0, existing);
      expect(provider.tasks, hasLength(1));
      expect(notifyCount, 0);

      const atStart = Task(
        id: 'start-id',
        title: 'На початок',
        priority: Task.priorityMedium,
      );
      provider.insertTask(-5, atStart);
      expect(provider.tasks.first.id, 'start-id');

      const atEnd = Task(
        id: 'end-id',
        title: 'У кінець',
        priority: Task.priorityHigh,
      );
      provider.insertTask(99, atEnd);
      expect(provider.tasks.last.id, 'end-id');
      expect(notifyCount, 2);
    });

    test('hasTitle порівнює назви без урахування регістру та пробілів на краях', () {
      provider.addTask('Купити молоко', Task.priorityMedium);

      expect(provider.hasTitle('Купити молоко'), isTrue);
      expect(provider.hasTitle('купити молоко '), isTrue);
      expect(provider.hasTitle('  КУПИТИ МОЛОКО  '), isTrue);
      expect(provider.hasTitle('Купити хліб'), isFalse);
      expect(provider.hasTitle('   '), isFalse);
    });
  });
}
