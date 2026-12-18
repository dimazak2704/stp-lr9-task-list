# Список завдань (ЛР9, Google Antigravity)

Flutter-застосунок із двома екранами: список завдань і форма додавання. Код згенерував агент Google Antigravity
у режимі планування, а я перевірив план, скоригував його, протестував застосунок і провів одну ітерацію доопрацювання.

## Що вміє

- додавати завдання з назвою і пріоритетом (низький / середній / високий);
- позначати завдання виконаним (назва закреслюється);
- видаляти свайпом вліво, з кнопкою «Скасувати» у SnackBar;
- не пускає порожню назву і дубль (без урахування регістру й пробілів на краях).

## Структура

```
lib/
  main.dart                    ChangeNotifierProvider, маршрути
  models/task.dart             модель Task
  providers/task_provider.dart стан списку (ChangeNotifier)
  screens/task_list_screen.dart
  screens/add_task_screen.dart
  widgets/priority_badge.dart  мітка пріоритету
test/
  task_provider_test.dart      unit-тести провайдера
  widget_test.dart             тести екранів
```

## Запуск

```bash
flutter pub get
flutter run -d chrome
flutter test
```

Flutter 3.50, Dart 3.14. Material-віджети імпортуються з `package:material_ui/material_ui.dart`.
