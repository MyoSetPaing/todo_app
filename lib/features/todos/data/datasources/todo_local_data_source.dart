import 'package:hive/hive.dart';

import '../../../../core/storage/encrypted_hive_storage.dart';
import '../models/todo_model.dart';

abstract interface class TodoLocalDataSource {
  Future<List<TodoModel>> getTodos();

  Future<void> addTodo(TodoModel todo);

  Future<void> updateTodo(TodoModel todo);

  Future<void> deleteTodo(String id);
}

class HiveTodoLocalDataSource implements TodoLocalDataSource {
  HiveTodoLocalDataSource(this._storage, {this.boxName = HiveBoxNames.todos});

  final EncryptedHiveStorage _storage;
  final String boxName;

  Future<Box<dynamic>> get _box => _storage.openBox(boxName);

  @override
  Future<List<TodoModel>> getTodos() async {
    final box = await _box;
    final todos =
        box.values.map((value) => TodoModel.fromJson(_jsonFrom(value))).toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return todos;
  }

  @override
  Future<void> addTodo(TodoModel todo) async {
    final box = await _box;
    await box.put(todo.id, todo.toJson());
  }

  @override
  Future<void> updateTodo(TodoModel todo) async {
    final box = await _box;
    await box.put(todo.id, todo.toJson());
  }

  @override
  Future<void> deleteTodo(String id) async {
    final box = await _box;
    await box.delete(id);
  }

  Map<String, dynamic> _jsonFrom(Object? value) {
    if (value is Map) {
      return Map<String, dynamic>.from(value);
    }

    throw const FormatException('Todo value must be a JSON map.');
  }
}
