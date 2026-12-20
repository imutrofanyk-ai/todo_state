/// Незмінна модель справи. Зміни виконуються через [copyWith].
class Todo {
  const Todo({
    required this.id,
    required this.title,
    this.description = '',
    this.done = false,
  });

  final int id;
  final String title;
  final String description;
  final bool done;

  Todo copyWith({String? title, String? description, bool? done}) {
    return Todo(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      done: done ?? this.done,
    );
  }
}
