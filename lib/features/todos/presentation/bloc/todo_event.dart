part of 'todo_bloc.dart';

sealed class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

final class TodosStarted extends TodoEvent {
  const TodosStarted();
}

final class TodoAdded extends TodoEvent {
  const TodoAdded(this.todo);

  final Todo todo;

  @override
  List<Object?> get props => <Object?>[todo];
}

final class TodoUpdated extends TodoEvent {
  const TodoUpdated(this.todo);

  final Todo todo;

  @override
  List<Object?> get props => <Object?>[todo];
}

final class TodoDeleted extends TodoEvent {
  const TodoDeleted(this.id);

  final String id;

  @override
  List<Object?> get props => <Object?>[id];
}

final class TodoCompletionToggled extends TodoEvent {
  const TodoCompletionToggled(this.todo);

  final Todo todo;

  @override
  List<Object?> get props => <Object?>[todo];
}
