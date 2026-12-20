import 'package:material_ui/material_ui.dart';

import '../state/todo_scope.dart';

/// Лічильник «виконано N з M» для AppBar. Підписаний на модель через of().
class TodoCounter extends StatelessWidget {
  const TodoCounter({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('build: TodoCounter');
    final model = TodoScope.of(context);
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Center(child: Text('виконано ${model.doneCount} з ${model.total}')),
    );
  }
}
