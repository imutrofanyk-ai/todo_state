# Список справ: базовий state management у Flutter

**Практична робота 6.1.** Дисципліна: «Програмування для мобільних платформ».
**Варіант 2: Список справ.**
Студент: Митрофанюк Іван, група АЛК-44.

Todo-застосунок зі списком справ, статистикою та екраном редагування.
Лише Flutter SDK, без `provider`, `flutter_bloc`, `flutter_riverpod`, `get`.

## Функціональність

1. Додавання справи з назвою та необов'язковим описом; порожня назва: помилка.
2. Позначення «виконано»; видалення свайпом (`Dismissible`) з «Скасувати» у `SnackBar`.
3. Фільтр «Усі / Активні / Виконані».
4. Екран редагування; зміни одразу видно в списку.
5. У `AppBar` лічильник «виконано N з M».

## Запуск

```bash
flutter create . --platforms=android,ios,web   # один раз: згенерує платформні каталоги
flutter pub get
flutter analyze
flutter test
flutter run
```

## Етапи роботи (git-теги)

| Тег | Що зроблено |
|---|---|
| `stage-1-lifting` | Список справ піднято до `TodoHost` (найближчий спільний предок); вниз іде конструкторами та колбеками, зміни через `setState`. |
| `stage-2-inherited` | Список винесено в `TodoModel extends ChangeNotifier` і надано через `TodoScope extends InheritedNotifier` зі статичним `of(context)`; проміжні віджети більше нічого не прокидають. |

Перегляд етапу 1: `git checkout stage-1-lifting`.

## Структура

```
lib/
  models/    todo.dart, todo_filter.dart
  state/     todo_model.dart, todo_scope.dart        (етап 1: todo_host.dart)
  screens/   todo_list_screen.dart, edit_todo_screen.dart
  widgets/   add_todo_form, filter_bar, todo_counter, todo_list_view, todo_tile
  main.dart
```

`Todo` — незмінний клас із `copyWith`. Модель надає `add`, `toggle`, `update`,
`remove`, `restore`.

## Таблиця стану

| Дані | Тип стану | Де живуть | Чому саме там |
|---|---|---|---|
| Перелік справ (`List<Todo>`) | Стан застосунку | `TodoModel` (етап 2); `TodoHost` (етап 1) | Потрібен лічильнику в `AppBar`, списку, плитці та екрану редагування, які в різних гілках дерева; його має пережити перехід між екранами. |
| Лічильник «виконано N з M» | Похідне від переліку | Обчислюється в `TodoModel` (`doneCount`, `total`) | Не зберігається окремо, щоб не розсинхронізуватися з переліком. |
| Обраний фільтр | Ефемерний | `setState` у `_TodoListScreenState` | Потрібен лише екрану списку; перебудова фільтра не має зачіпати форму чи лічильник. |
| Текст у полі нової справи, помилка валідації | Ефемерний | `_AddTodoFormState` + `TextEditingController` | Стосується тільки форми; поки справа не додана, решті застосунку це не потрібно. |
| Текст на екрані редагування, помилка валідації | Ефемерний | `_EditTodoScreenState` + `TextEditingController` | Чернетка не повинна потрапляти в список, доки користувач не натисне «Зберегти». |

Усі `TextEditingController` звільняються в `dispose()`; `TodoModel` звільняється в
`dispose()` стану `_TodoAppState`.

## Як працює етап 2

- `TodoApp` створює `TodoModel` і кладе його у `TodoScope` **над** `MaterialApp`,
  тому модель доступна й на екрані редагування.
- `TodoScope.of(context)` читає модель і **підписує** віджет: його буде
  перебудовано при `notifyListeners()`. Так роблять `TodoCounter`
  та `TodoListView`.
- `TodoScope.read(context)` читає модель **без підписки**: так викликаються
  `add`, `toggle`, `update`, `remove`, `restore` з колбеків. Тому `AddTodoForm`
  не перебудовується, коли змінюється список.

## Журнал перебудов (етап 2)

У `build()` ключових віджетів стоїть `debugPrint('build: <Віджет>')`. Очікуваний
вивід у консолі `flutter run` (дії виконуються по черзі в запущеному застосунку):

```text
# Запуск застосунку
build: AddTodoForm
build: TodoCounter
build: TodoListView

# Додали справу «Купити молоко»
build: TodoCounter
build: TodoListView
build: TodoTile#1

# Позначили справу виконаною (чекбокс)
build: TodoCounter
build: TodoListView
build: TodoTile#1
```

Під час позначення справи **немає** рядка `build: AddTodoForm`: поле введення
не перебудовується. Те саме перевіряє тест у `test/widget_test.dart`.

> Перед здачею замініть цей блок фрагментом зі свого запуску `flutter run`
> (правда з консолі краща за очікувану).

## Скриншоти основних екранів

> Додайте свої скриншоти (список, фільтр, SnackBar «Скасувати», екран
> редагування) у `docs/screenshots/` і підключіть тут:
>
> `![Список справ](docs/screenshots/list.png)`
> `![Редагування](docs/screenshots/edit.png)`
