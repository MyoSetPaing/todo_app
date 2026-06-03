import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todos/data/datasources/todo_local_data_source.dart';
import 'package:todo_app/features/todos/data/repositories/todo_repository_impl.dart';
import 'package:todo_app/features/todos/domain/entities/todo.dart';
import 'package:todo_app/features/todos/domain/repositories/todo_repository.dart';

import '../../../../helpers/fake_todo_repository.dart';
import '../../../../helpers/test_storage.dart';

void main() {
  late TestHiveHost hiveHost;
  late String boxName;
  late TodoRepository repository;

  setUpAll(() {
    hiveHost = TestHiveHost.init('todo_repository_test');
  });

  setUp(() {
    boxName = 'todos_${DateTime.now().microsecondsSinceEpoch}';
    final localDataSource = HiveTodoLocalDataSource(
      testStorage(),
      boxName: boxName,
    );
    repository = TodoRepositoryImpl(localDataSource);
  });

  tearDown(() async {
    await hiveHost.deleteBox(boxName);
  });

  tearDownAll(() async {
    await hiveHost.dispose();
  });

  test('addTodo stores a todo', () async {
    final todo = testTodo(id: '1');

    await repository.addTodo(todo);

    final todos = await repository.getTodos();
    expect(todos, contains(todo));
  });

  test('getTodos returns todos sorted by createdAt descending', () async {
    final olderTodo = testTodo(
      id: '1',
      title: 'Older',
      createdAt: DateTime.utc(2026),
    );
    final newerTodo = testTodo(
      id: '2',
      title: 'Newer',
      createdAt: DateTime.utc(2026, 1, 2),
    );

    await repository.addTodo(olderTodo);
    await repository.addTodo(newerTodo);

    final todos = await repository.getTodos();
    expect(todos, <Todo>[newerTodo, olderTodo]);
  });

  test('updateTodo replaces an existing todo', () async {
    final todo = testTodo(id: '1');
    final updatedTodo = todo.copyWith(
      title: 'Updated title',
      isCompleted: true,
      updatedAt: DateTime.utc(2026, 1, 3),
    );

    await repository.addTodo(todo);
    await repository.updateTodo(updatedTodo);

    final todos = await repository.getTodos();
    expect(todos.single, updatedTodo);
  });

  test('deleteTodo removes a todo', () async {
    final todo = testTodo(id: '1');

    await repository.addTodo(todo);
    await repository.deleteTodo(todo.id);

    final todos = await repository.getTodos();
    expect(todos, isEmpty);
  });
}
