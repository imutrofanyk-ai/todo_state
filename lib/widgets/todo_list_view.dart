import 'package:flutter/material.dart';

import '../models/todo.dart';
import 'todo_tile.dart';

/// Список справ зі свайпом (Dismissible) і «Скасувати» у SnackBar.
/// ЕТАП 1: усе потрібне приходить конструктором.
class TodoListView extends StatelessWidget {
  const TodoListView({
    super.key,
    required this.todos,
    required this.onToggle,
    required this.onEdit,
    required this.onRemove,
    required this.onRestore,
  });

  final List<Todo> todos;
  final void Function(int id) onToggle;
  final void Function(Todo todo) onEdit;
  final int Function(int id) onRemove;
  final void Function(int index, Todo todo) onRestore;

  @override
  Widget build(BuildContext context) {
    if (todos.isEmpty) {
      return const Center(child: Text('Справ немає'));
    }
    return ListView.builder(
      itemCount: todos.length,
      itemBuilder: (context, i) {
        final todo = todos[i];
        return Dismissible(
          key: ValueKey(todo.id),
          background: Container(
            color: Colors.red.shade400,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(left: 16),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          secondaryBackground: Container(
            color: Colors.red.shade400,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 16),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (_) {
            final index = onRemove(todo.id);
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text('Видалено «${todo.title}»'),
                  action: SnackBarAction(
                    label: 'Скасувати',
                    onPressed: () => onRestore(index, todo),
                  ),
                ),
              );
          },
          child: TodoTile(
            todo: todo,
            onToggle: () => onToggle(todo.id),
            onTap: () => onEdit(todo),
          ),
        );
      },
    );
  }
}
