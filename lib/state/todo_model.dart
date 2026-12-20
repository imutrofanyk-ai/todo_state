import 'dart:collection';

import 'package:flutter/foundation.dart';

import '../models/todo.dart';

/// ЕТАП 2. Спільний стан застосунку (перелік справ) винесено в ChangeNotifier.
/// Кожна зміна завершується notifyListeners().
class TodoModel extends ChangeNotifier {
  final List<Todo> _todos = [];
  int _nextId = 1;

  UnmodifiableListView<Todo> get todos => UnmodifiableListView(_todos);

  int get total => _todos.length;

  int get doneCount => _todos.where((t) => t.done).length;

  void add(String title, String description) {
    _todos.add(Todo(id: _nextId++, title: title, description: description));
    notifyListeners();
  }

  void toggle(int id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index < 0) return;
    _todos[index] = _todos[index].copyWith(done: !_todos[index].done);
    notifyListeners();
  }

  void update(int id, String title, String description) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index < 0) return;
    _todos[index] =
        _todos[index].copyWith(title: title, description: description);
    notifyListeners();
  }

  /// Повертає позицію, з якої справу видалено, щоб її можна було відновити.
  int remove(int id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index < 0) return -1;
    _todos.removeAt(index);
    notifyListeners();
    return index;
  }

  void restore(int index, Todo todo) {
    _todos.insert(index.clamp(0, _todos.length), todo);
    notifyListeners();
  }
}
