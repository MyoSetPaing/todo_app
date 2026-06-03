import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc(this._repository) : super(const TodoState()) {
    on<TodosStarted>(_onTodosStarted);
    on<TodoAdded>(_onTodoAdded);
    on<TodoUpdated>(_onTodoUpdated);
    on<TodoDeleted>(_onTodoDeleted);
    on<TodoCompletionToggled>(_onTodoCompletionToggled);
  }

  final TodoRepository _repository;

  Future<void> _onTodosStarted(
    TodosStarted event,
    Emitter<TodoState> emit,
  ) async {
    emit(state.copyWith(status: TodoStatus.loading));

    try {
      final todos = await _repository.getTodos();
      emit(
        state.copyWith(
          status: TodoStatus.success,
          todos: todos,
          clearErrorMessage: true,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: TodoStatus.failure,
          errorMessage: TodoErrorMessage.loading,
        ),
      );
    }
  }

  Future<void> _onTodoAdded(TodoAdded event, Emitter<TodoState> emit) async {
    try {
      await _repository.addTodo(event.todo);
      final todos = await _repository.getTodos();
      emit(
        state.copyWith(
          status: TodoStatus.success,
          todos: todos,
          clearErrorMessage: true,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: TodoStatus.failure,
          errorMessage: TodoErrorMessage.saving,
        ),
      );
    }
  }

  Future<void> _onTodoUpdated(
    TodoUpdated event,
    Emitter<TodoState> emit,
  ) async {
    try {
      await _repository.updateTodo(event.todo);
      final todos = await _repository.getTodos();
      emit(
        state.copyWith(
          status: TodoStatus.success,
          todos: todos,
          clearErrorMessage: true,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: TodoStatus.failure,
          errorMessage: TodoErrorMessage.saving,
        ),
      );
    }
  }

  Future<void> _onTodoDeleted(
    TodoDeleted event,
    Emitter<TodoState> emit,
  ) async {
    try {
      await _repository.deleteTodo(event.id);
      final todos = await _repository.getTodos();
      emit(
        state.copyWith(
          status: TodoStatus.success,
          todos: todos,
          clearErrorMessage: true,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: TodoStatus.failure,
          errorMessage: TodoErrorMessage.deleting,
        ),
      );
    }
  }

  Future<void> _onTodoCompletionToggled(
    TodoCompletionToggled event,
    Emitter<TodoState> emit,
  ) async {
    final todo = event.todo.copyWith(
      isCompleted: !event.todo.isCompleted,
      updatedAt: DateTime.now(),
    );

    try {
      await _repository.updateTodo(todo);
      final todos = await _repository.getTodos();
      emit(
        state.copyWith(
          status: TodoStatus.success,
          todos: todos,
          clearErrorMessage: true,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: TodoStatus.failure,
          errorMessage: TodoErrorMessage.saving,
        ),
      );
    }
  }
}
