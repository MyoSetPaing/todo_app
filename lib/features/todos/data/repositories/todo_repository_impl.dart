import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/todo_local_data_source.dart';
import '../models/todo_model.dart';

class TodoRepositoryImpl implements TodoRepository {
  const TodoRepositoryImpl(this._localDataSource);

  final TodoLocalDataSource _localDataSource;

  @override
  Future<List<Todo>> getTodos() async {
    final todos = await _localDataSource.getTodos();
    return todos.map((todo) => todo.toEntity()).toList();
  }

  @override
  Future<void> addTodo(Todo todo) {
    return _localDataSource.addTodo(TodoModel.fromEntity(todo));
  }

  @override
  Future<void> updateTodo(Todo todo) {
    return _localDataSource.updateTodo(TodoModel.fromEntity(todo));
  }

  @override
  Future<void> deleteTodo(String id) {
    return _localDataSource.deleteTodo(id);
  }
}
