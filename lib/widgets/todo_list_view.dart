import 'package:material_ui/material_ui.dart';

import '../models/todo_filter.dart';
import '../state/todo_scope.dart';
import 'todo_tile.dart';

/// Список справ зі свайпом (Dismissible) і «Скасувати» у SnackBar.
/// ЕТАП 2: модель береться з TodoScope; прокидання через проміжні віджети
/// прибрано, приходить лише ефемерний [filter].
class TodoListView extends StatelessWidget {
  const TodoListView({super.key, required this.filter});

  final TodoFilter filter;

  @override
  Widget build(BuildContext context) {
    debugPrint('build: TodoListView');
    final model = TodoScope.of(context);
    final visible = model.todos.where(filter.matches).toList();

    if (visible.isEmpty) {
      return const Center(child: Text('Справ немає'));
    }
    return ListView.builder(
      itemCount: visible.length,
      itemBuilder: (context, i) {
        final todo = visible[i];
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
            final store = TodoScope.read(context);
            final index = store.remove(todo.id);
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text('Видалено «${todo.title}»'),
                  action: SnackBarAction(
                    label: 'Скасувати',
                    onPressed: () => store.restore(index, todo),
                  ),
                ),
              );
          },
          child: TodoTile(todo: todo),
        );
      },
    );
  }
}
