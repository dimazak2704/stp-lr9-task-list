import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'providers/task_provider.dart';
import 'screens/add_task_screen.dart';
import 'screens/task_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TaskProvider(),
      child: MaterialApp(
        title: 'Список завдань',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        ),
        initialRoute: TaskListScreen.routeName,
        routes: {
          TaskListScreen.routeName: (_) => const TaskListScreen(),
          AddTaskScreen.routeName: (_) => const AddTaskScreen(),
        },
      ),
    );
  }
}
