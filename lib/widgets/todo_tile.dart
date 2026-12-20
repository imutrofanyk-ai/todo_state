import 'package:material_ui/material_ui.dart';

import '../models/todo.dart';
import '../screens/edit_todo_screen.dart';
import '../state/todo_scope.dart';

/// Один рядок списку: чекбокс «виконано», назва, опис.
/// Дії йдуть у модель через TodoScope.read (без підписки).
class TodoTile extends StatelessWidget {
  const TodoTile({super.key, required this.todo});

  final Todo todo;

  @override
  Widget build(BuildContext context) {
    debugPrint('build: TodoTile#${todo.id}');
    return ListTile(
      leading: Checkbox(
        value: todo.done,
        onChanged: (_) => TodoScope.read(context).toggle(todo.id),
      ),
      title: Text(
        todo.title,
        style: todo.done
            ? const TextStyle(decoration: TextDecoration.lineThrough)
            : null,
      ),
      subtitle: todo.description.isEmpty ? null : Text(todo.description),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => EditTodoScreen(todo: todo)),
      ),
    );
  }
}
