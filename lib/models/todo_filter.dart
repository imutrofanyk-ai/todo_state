import 'todo.dart';

/// Фільтр списку: «Усі / Активні / Виконані».
/// Це ефемерний стан екрана списку, тому живе в setState екрана.
enum TodoFilter {
  all('Усі'),
  active('Активні'),
  completed('Виконані');

  const TodoFilter(this.label);

  final String label;

  bool matches(Todo todo) {
    switch (this) {
      case TodoFilter.all:
        return true;
      case TodoFilter.active:
        return !todo.done;
      case TodoFilter.completed:
        return todo.done;
    }
  }
}
