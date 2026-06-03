part of 'todo_bloc.dart';

enum TodoStatus { initial, loading, success, failure }

enum TodoErrorMessage { loading, saving, deleting }

class TodoState extends Equatable {
  const TodoState({
    this.status = TodoStatus.initial,
    this.todos = const <Todo>[],
    this.errorMessage,
  });

  final TodoStatus status;
  final List<Todo> todos;
  final TodoErrorMessage? errorMessage;

  TodoState copyWith({
    TodoStatus? status,
    List<Todo>? todos,
    TodoErrorMessage? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return TodoState(
      status: status ?? this.status,
      todos: todos ?? this.todos,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, todos, errorMessage];
}
