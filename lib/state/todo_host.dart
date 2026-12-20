import 'package:flutter/material.dart';

import '../models/todo.dart';
import '../screens/todo_list_screen.dart';

/// ЕТАП 1. Найближчий спільний предок усіх екранів і віджетів, яким потрібен
/// перелік справ. Тут живе спільний стан застосунку (список справ), а вниз
/// він передається конструкторами та колбеками, що викликають setState.
class TodoHost extends StatefulWidget {
  const TodoHost({super.key});

  @override
  State<TodoHost> createState() => _TodoHostState();
}

class _TodoHostState extends State<TodoHost> {
  final List<Todo> _todos = [];
  int _nextId = 1;

  void _add(String title, String description) {
    setState(() {
      _todos.add(Todo(id: _nextId++, title: title, description: description));
    });
  }

  void _toggle(int id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index < 0) return;
    setState(() {
      _todos[index] = _todos[index].copyWith(done: !_todos[index].done);
    });
  }

  void _update(int id, String title, String description) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index < 0) return;
    setState(() {
      _todos[index] =
          _todos[index].copyWith(title: title, description: description);
    });
  }

  /// Повертає позицію, з якої справу видалено, щоб її можна було відновити.
  int _remove(int id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index < 0) return -1;
    setState(() {
      _todos.removeAt(index);
    });
    return index;
  }

  void _restore(int index, Todo todo) {
    setState(() {
      _todos.insert(index.clamp(0, _todos.length), todo);
    });
  }

  @override
  Widget build(BuildContext context) {
    return TodoListScreen(
      todos: List<Todo>.unmodifiable(_todos),
      onAdd: _add,
      onToggle: _toggle,
      onUpdate: _update,
      onRemove: _remove,
      onRestore: _restore,
    );
  }
}
