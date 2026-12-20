import 'package:material_ui/material_ui.dart';

import '../models/todo.dart';
import '../state/todo_scope.dart';

/// Екран редагування справи (ЕТАП 2: зберігає прямо в моделі через TodoScope).
class EditTodoScreen extends StatefulWidget {
  const EditTodoScreen({super.key, required this.todo});

  final Todo todo;

  @override
  State<EditTodoScreen> createState() => _EditTodoScreenState();
}

class _EditTodoScreenState extends State<EditTodoScreen> {
  late final TextEditingController _titleController =
      TextEditingController(text: widget.todo.title);
  late final TextEditingController _descriptionController =
      TextEditingController(text: widget.todo.description);
  String? _error;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _save() {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      setState(() => _error = 'Назва не може бути порожньою');
      return;
    }
    TodoScope.read(context)
        .update(widget.todo.id, title, _descriptionController.text.trim());
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build: EditTodoScreen');
    return Scaffold(
      appBar: AppBar(title: const Text('Редагування справи')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              key: const Key('editTitleField'),
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Назва справи',
                errorText: _error,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('editDescriptionField'),
              controller: _descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Опис',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(
                key: const Key('saveButton'),
                onPressed: _save,
                child: const Text('Зберегти'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
