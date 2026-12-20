import 'package:flutter/material.dart';

import '../models/todo.dart';
import '../models/todo_filter.dart';
import '../widgets/add_todo_form.dart';
import '../widgets/filter_bar.dart';
import '../widgets/todo_counter.dart';
import '../widgets/todo_list_view.dart';
import 'edit_todo_screen.dart';

/// Екран списку. Перелік справ приходить зверху (стан застосунку),
/// а обраний фільтр — ефемерний стан цього екрана (setState).
class TodoListScreen extends StatefulWidget {
  const TodoListScreen({
    super.key,
    required this.todos,
    required this.onAdd,
    required this.onToggle,
    required this.onUpdate,
    required this.onRemove,
    required this.onRestore,
  });

  final List<Todo> todos;
  final void Function(String title, String description) onAdd;
  final void Function(int id) onToggle;
  final void Function(int id, String title, String description) onUpdate;
  final int Function(int id) onRemove;
  final void Function(int index, Todo todo) onRestore;

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  TodoFilter _filter = TodoFilter.all;

  void _openEditor(Todo todo) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EditTodoScreen(
          todo: todo,
          onSave: (title, description) =>
              widget.onUpdate(todo.id, title, description),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final doneCount = widget.todos.where((t) => t.done).length;
    final visible = widget.todos.where(_filter.matches).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Справи'),
        actions: [TodoCounter(done: doneCount, total: widget.todos.length)],
      ),
      body: Column(
        children: [
          AddTodoForm(onAdd: widget.onAdd),
          FilterBar(
            filter: _filter,
            onChanged: (f) => setState(() => _filter = f),
          ),
          Expanded(
            child: TodoListView(
              todos: visible,
              onToggle: widget.onToggle,
              onEdit: _openEditor,
              onRemove: widget.onRemove,
              onRestore: widget.onRestore,
            ),
          ),
        ],
      ),
    );
  }
}
