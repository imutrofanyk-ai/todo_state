import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_state/main.dart';

Future<void> addTodo(WidgetTester tester, String title) async {
  await tester.enterText(find.byKey(const Key('titleField')), title);
  await tester.tap(find.byKey(const Key('addButton')));
  await tester.pump();
}

void main() {
  testWidgets('порожня назва — помилка, справа не додається', (tester) async {
    await tester.pumpWidget(const TodoApp());
    await tester.tap(find.byKey(const Key('addButton')));
    await tester.pump();
    expect(find.text('Назва не може бути порожньою'), findsOneWidget);
    expect(find.text('виконано 0 з 0'), findsOneWidget);
  });

  testWidgets('додавання та позначення виконаною оновлює лічильник',
      (tester) async {
    await tester.pumpWidget(const TodoApp());
    await addTodo(tester, 'Купити молоко');
    expect(find.text('Купити молоко'), findsOneWidget);
    expect(find.text('виконано 0 з 1'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(find.text('виконано 1 з 1'), findsOneWidget);
  });

  testWidgets('фільтр «Виконані» ховає активні справи', (tester) async {
    await tester.pumpWidget(const TodoApp());
    await addTodo(tester, 'Перша');
    await addTodo(tester, 'Друга');
    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();

    await tester.tap(find.text('Виконані'));
    await tester.pump();
    expect(find.text('Перша'), findsOneWidget);
    expect(find.text('Друга'), findsNothing);
  });

  testWidgets('свайп видаляє, «Скасувати» повертає справу', (tester) async {
    await tester.pumpWidget(const TodoApp());
    await addTodo(tester, 'Тимчасова');

    await tester.drag(find.text('Тимчасова'), const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(find.text('Тимчасова'), findsNothing);

    await tester.tap(find.text('Скасувати'));
    await tester.pumpAndSettle();
    expect(find.text('Тимчасова'), findsOneWidget);
  });

  testWidgets('зміни з екрана редагування видно в списку', (tester) async {
    await tester.pumpWidget(const TodoApp());
    await addTodo(tester, 'Стара назва');

    await tester.tap(find.text('Стара назва'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('editTitleField')), 'Нова назва');
    await tester.tap(find.byKey(const Key('saveButton')));
    await tester.pumpAndSettle();

    expect(find.text('Нова назва'), findsOneWidget);
    expect(find.text('Стара назва'), findsNothing);
  });

  testWidgets('позначення справи не перебудовує поле введення (етап 2)',
      (tester) async {
    await tester.pumpWidget(const TodoApp());
    await addTodo(tester, 'Справа');

    final log = <String>[];
    final original = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) => log.add(message ?? '');
    addTearDown(() => debugPrint = original);

    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    expect(log, contains('build: TodoCounter'));
    expect(log, contains('build: TodoListView'));
    expect(log, isNot(contains('build: AddTodoForm')));
  });
}
