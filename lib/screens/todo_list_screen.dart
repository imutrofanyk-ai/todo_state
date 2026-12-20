import 'package:material_ui/material_ui.dart';

import '../models/todo_filter.dart';
import '../widgets/add_todo_form.dart';
import '../widgets/filter_bar.dart';
import '../widgets/todo_counter.dart';
import '../widgets/todo_list_view.dart';

/// Екран списку. Він сам НЕ підписаний на модель: тримає лише ефемерний
/// фільтр (setState), а кожен вкладений віджет бере потрібне з TodoScope.
class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  TodoFilter _filter = TodoFilter.all;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Справи'),
        actions: const [TodoCounter()],
      ),
      body: Column(
        children: [
          const AddTodoForm(),
          FilterBar(
            filter: _filter,
            onChanged: (f) => setState(() => _filter = f),
          ),
          Expanded(child: TodoListView(filter: _filter)),
        ],
      ),
    );
  }
}
