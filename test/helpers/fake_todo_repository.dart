import 'package:todo_app/features/todos/domain/entities/todo.dart';
import 'package:todo_app/features/todos/domain/repositories/todo_repository.dart';

class FakeTodoRepository implements TodoRepository {
  FakeTodoRepository([List<Todo> todos = const <Todo>[]])
    : _todos = List<Todo>.from(todos);

  final List<Todo> _todos;

  @override
  Future<List<Todo>> getTodos() async => List<Todo>.from(_todos);

  @override
  Future<void> addTodo(Todo todo) async {
    _todos.add(todo);
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    final index = _todos.indexWhere((item) => item.id == todo.id);
    if (index == -1) {
      return;
    }
    _todos[index] = todo;
  }

  @override
  Future<void> deleteTodo(String id) async {
    _todos.removeWhere((todo) => todo.id == id);
  }
}

Todo testTodo({
  required String id,
  String title = 'Title',
  String description = '',
  bool isCompleted = false,
  DateTime? createdAt,
  DateTime? updatedAt,
}) {
  final created = createdAt ?? DateTime.utc(2026);

  return Todo(
    id: id,
    title: title,
    description: description,
    isCompleted: isCompleted,
    createdAt: created,
    updatedAt: updatedAt ?? created,
  );
}
