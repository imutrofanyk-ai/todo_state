import 'package:material_ui/material_ui.dart';

import 'screens/todo_list_screen.dart';
import 'state/todo_model.dart';
import 'state/todo_scope.dart';

void main() => runApp(const TodoApp());

/// Володіє моделлю (створює й звільняє її) і надає її всьому застосунку.
/// TodoScope стоїть вище MaterialApp, тому модель видно й на pushed-екранах.
class TodoApp extends StatefulWidget {
  const TodoApp({super.key});

  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  final TodoModel _model = TodoModel();

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TodoScope(
      model: _model,
      child: MaterialApp(
        title: 'Список справ',
        theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
        home: const TodoListScreen(),
      ),
    );
  }
}
