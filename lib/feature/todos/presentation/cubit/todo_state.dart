part of 'todo_cubit.dart';

sealed class TodoState extends Equatable {
  const TodoState();

  @override
  List<Object?> get props => [];
}

final class TodoInitial extends TodoState {
  const TodoInitial();
}

final class TodoLoading extends TodoState {
  const TodoLoading();
}

final class TodoLoaded extends TodoState {
  const TodoLoaded({
    required this.todos,
  });

  final List<Todo> todos;

  @override
  List<Object?> get props => [todos];
}

final class TodoEmpty extends TodoState {
  const TodoEmpty();
}

final class TodoError extends TodoState {
  const TodoError({
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [message];
}
