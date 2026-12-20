import 'package:flutter/widgets.dart';

import 'todo_model.dart';

/// Надає [TodoModel] усьому піддереву. Коли модель викликає notifyListeners(),
/// перебудовуються лише ті віджети, які підписалися через [TodoScope.of].
class TodoScope extends InheritedNotifier<TodoModel> {
  const TodoScope({
    super.key,
    required TodoModel model,
    required super.child,
  }) : super(notifier: model);

  /// Читає модель І підписує віджет на її зміни (віджет буде перебудовано).
  static TodoModel of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<TodoScope>();
    assert(scope != null, 'TodoScope не знайдено вище в дереві віджетів');
    return scope!.notifier!;
  }

  /// Читає модель БЕЗ підписки: для викликів у колбеках (додати, видалити),
  /// коли віджету не треба перебудовуватися при зміні стану.
  static TodoModel read(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<TodoScope>();
    assert(scope != null, 'TodoScope не знайдено вище в дереві віджетів');
    return scope!.notifier!;
  }
}
