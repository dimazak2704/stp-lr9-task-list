import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:task_list_app/main.dart';
import 'package:task_list_app/widgets/priority_badge.dart';

Future<void> _addTaskViaUi(
  WidgetTester tester, {
  required String title,
  String? priorityLabel,
}) async {
  await tester.tap(find.byType(FloatingActionButton));
  await tester.pumpAndSettle();

  await tester.enterText(find.byType(TextField), title);

  if (priorityLabel != null) {
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text(priorityLabel).last);
    await tester.pumpAndSettle();
  }

  await tester.tap(find.widgetWithText(FilledButton, 'Зберегти'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('відображає AppBar «Мої завдання» та порожній стан', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Мої завдання'), findsOneWidget);
    expect(find.text('Поки що немає завдань'), findsOneWidget);
    expect(
      find.text('Натисніть «+», щоб додати перше завдання'),
      findsOneWidget,
    );
  });

  testWidgets('валідує порожню назву на екрані додавання', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(find.text('Нове завдання'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Зберегти'));
    await tester.pumpAndSettle();

    expect(find.text('Введіть назву завдання'), findsOneWidget);
    expect(find.text('Нове завдання'), findsOneWidget);
  });

  testWidgets('додає завдання з пріоритетом і перемикає стан виконання', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await _addTaskViaUi(
      tester,
      title: 'Здати лабораторну №9',
      priorityLabel: 'Високий',
    );

    expect(find.text('Мої завдання'), findsOneWidget);
    expect(find.text('Здати лабораторну №9'), findsOneWidget);
    expect(find.byType(PriorityBadge), findsOneWidget);
    expect(find.text('Високий'), findsOneWidget);

    var titleText = tester.widget<Text>(find.text('Здати лабораторну №9'));
    expect(titleText.style?.decoration, isNot(TextDecoration.lineThrough));

    await tester.tap(find.byType(CheckboxListTile));
    await tester.pumpAndSettle();

    titleText = tester.widget<Text>(find.text('Здати лабораторну №9'));
    expect(titleText.style?.decoration, TextDecoration.lineThrough);
  });

  testWidgets('видалення свайпом і дія «Скасувати» повертають завдання на те саме місце', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await _addTaskViaUi(tester, title: 'Перше завдання', priorityLabel: 'Низький');
    await _addTaskViaUi(tester, title: 'Друге завдання', priorityLabel: 'Середній');
    await _addTaskViaUi(tester, title: 'Третє завдання', priorityLabel: 'Високий');

    // Свайп вліво по середньому завданню
    await tester.drag(find.text('Друге завдання'), const Offset(-500, 0));
    await tester.pumpAndSettle();

    expect(find.text('Друге завдання'), findsNothing);
    expect(find.text('Завдання «Друге завдання» видалено'), findsOneWidget);
    expect(find.text('Скасувати'), findsOneWidget);

    // Натискання «Скасувати» повертає завдання на ту саму позицію (індекс 1)
    await tester.tap(find.text('Скасувати'));
    await tester.pumpAndSettle();

    expect(find.text('Друге завдання'), findsOneWidget);

    final tiles = tester.widgetList<CheckboxListTile>(
      find.byType(CheckboxListTile),
    );
    final titles = tiles.map((tile) => (tile.title as Text).data).toList();
    expect(titles, ['Перше завдання', 'Друге завдання', 'Третє завдання']);
  });

  testWidgets('не дозволяє додати дубль завдання без урахування регістру та пробілів', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await _addTaskViaUi(tester, title: 'Купити молоко');

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'купити молоко ');
    await tester.tap(find.widgetWithText(FilledButton, 'Зберегти'));
    await tester.pumpAndSettle();

    expect(find.text('Таке завдання вже є'), findsOneWidget);
    expect(find.text('Нове завдання'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.byType(CheckboxListTile), findsOneWidget);
    expect(find.text('Купити молоко'), findsOneWidget);
  });
}
