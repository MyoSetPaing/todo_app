import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todo_app/features/todos/domain/entities/todo.dart';
import 'package:todo_app/features/todos/domain/repositories/todo_repository.dart';
import 'package:todo_app/features/todos/presentation/bloc/todo_bloc.dart';

import '../../../../helpers/fake_todo_repository.dart';

class _MockTodoRepository extends Mock implements TodoRepository {}

void main() {
  late TodoRepository repository;

  final todo = testTodo(id: '1');
  final updatedTodo = todo.copyWith(
    title: 'Updated',
    updatedAt: DateTime.utc(2026, 1, 2),
  );
  final completedTodo = todo.copyWith(
    isCompleted: true,
    updatedAt: DateTime.utc(2026, 1, 3),
  );

  setUpAll(() {
    registerFallbackValue(todo);
  });

  setUp(() {
    repository = _MockTodoRepository();
  });

  blocTest<TodoBloc, TodoState>(
    'TodosStarted emits loading then success',
    build: () {
      when(() => repository.getTodos()).thenAnswer((_) async => <Todo>[todo]);
      return TodoBloc(repository);
    },
    act: (bloc) => bloc.add(const TodosStarted()),
    expect: () => <TodoState>[
      const TodoState(status: TodoStatus.loading),
      TodoState(status: TodoStatus.success, todos: <Todo>[todo]),
    ],
    verify: (_) {
      verify(() => repository.getTodos()).called(1);
    },
  );

  blocTest<TodoBloc, TodoState>(
    'TodoAdded stores todo and emits updated state',
    build: () {
      when(() => repository.addTodo(todo)).thenAnswer((_) async {});
      when(() => repository.getTodos()).thenAnswer((_) async => <Todo>[todo]);
      return TodoBloc(repository);
    },
    act: (bloc) => bloc.add(TodoAdded(todo)),
    expect: () => <TodoState>[
      TodoState(status: TodoStatus.success, todos: <Todo>[todo]),
    ],
    verify: (_) {
      verify(() => repository.addTodo(todo)).called(1);
      verify(() => repository.getTodos()).called(1);
    },
  );

  blocTest<TodoBloc, TodoState>(
    'TodoUpdated updates todo and emits updated state',
    build: () {
      when(() => repository.updateTodo(updatedTodo)).thenAnswer((_) async {});
      when(
        () => repository.getTodos(),
      ).thenAnswer((_) async => <Todo>[updatedTodo]);
      return TodoBloc(repository);
    },
    seed: () => TodoState(status: TodoStatus.success, todos: <Todo>[todo]),
    act: (bloc) => bloc.add(TodoUpdated(updatedTodo)),
    expect: () => <TodoState>[
      TodoState(status: TodoStatus.success, todos: <Todo>[updatedTodo]),
    ],
    verify: (_) {
      verify(() => repository.updateTodo(updatedTodo)).called(1);
      verify(() => repository.getTodos()).called(1);
    },
  );

  blocTest<TodoBloc, TodoState>(
    'TodoDeleted deletes todo and emits updated state',
    build: () {
      when(() => repository.deleteTodo(todo.id)).thenAnswer((_) async {});
      when(() => repository.getTodos()).thenAnswer((_) async => <Todo>[]);
      return TodoBloc(repository);
    },
    seed: () => TodoState(status: TodoStatus.success, todos: <Todo>[todo]),
    act: (bloc) => bloc.add(TodoDeleted(todo.id)),
    expect: () => const <TodoState>[
      TodoState(status: TodoStatus.success, todos: <Todo>[]),
    ],
    verify: (_) {
      verify(() => repository.deleteTodo(todo.id)).called(1);
      verify(() => repository.getTodos()).called(1);
    },
  );

  blocTest<TodoBloc, TodoState>(
    'TodoCompletionToggled toggles completion and emits updated state',
    build: () {
      when(() => repository.updateTodo(any())).thenAnswer((_) async {});
      when(
        () => repository.getTodos(),
      ).thenAnswer((_) async => <Todo>[completedTodo]);
      return TodoBloc(repository);
    },
    seed: () => TodoState(status: TodoStatus.success, todos: <Todo>[todo]),
    act: (bloc) => bloc.add(TodoCompletionToggled(todo)),
    expect: () => <TodoState>[
      TodoState(status: TodoStatus.success, todos: <Todo>[completedTodo]),
    ],
    verify: (_) {
      final capturedTodo =
          verify(() => repository.updateTodo(captureAny())).captured.single
              as Todo;

      expect(capturedTodo.id, todo.id);
      expect(capturedTodo.isCompleted, isTrue);
      verify(() => repository.getTodos()).called(1);
    },
  );
}
