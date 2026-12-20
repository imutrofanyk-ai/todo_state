import 'package:material_ui/material_ui.dart';

import '../state/todo_scope.dart';

/// Форма додавання справи. Текст у полях і повідомлення про помилку —
/// ефемерний стан цього віджета (setState + TextEditingController).
/// Модель читається через TodoScope.read, тобто БЕЗ підписки: позначення
/// чи видалення справи цю форму не перебудовує.
class AddTodoForm extends StatefulWidget {
  const AddTodoForm({super.key});

  @override
  State<AddTodoForm> createState() => _AddTodoFormState();
}

class _AddTodoFormState extends State<AddTodoForm> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      setState(() => _error = 'Назва не може бути порожньою');
      return;
    }
    TodoScope.read(context).add(title, _descriptionController.text.trim());
    _titleController.clear();
    _descriptionController.clear();
    setState(() => _error = null);
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build: AddTodoForm');
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Column(
        children: [
          TextField(
            key: const Key('titleField'),
            controller: _titleController,
            decoration: InputDecoration(
              labelText: 'Назва справи',
              errorText: _error,
              border: const OutlineInputBorder(),
            ),
            textInputAction: TextInputAction.next,
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
          ),
          const SizedBox(height: 8),
          TextField(
            key: const Key('descriptionField'),
            controller: _descriptionController,
            decoration: const InputDecoration(
              labelText: 'Опис (необов\u2019язково)',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.icon(
              key: const Key('addButton'),
              onPressed: _submit,
              icon: const Icon(Icons.add),
              label: const Text('Додати'),
            ),
          ),
        ],
      ),
    );
  }
}
