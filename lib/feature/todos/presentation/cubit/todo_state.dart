part of 'todo_cubit.dart';

sealed class TodoState extends Equatable {
  const TodoState();

  @override
  List<Object> get props => [];
}

final class TodoInitial extends TodoState {}

final class TodoLoading extends TodoState {}

final class TodoLoaded extends TodoState {
  const TodoLoaded({required this.todos});

  final List<Todo> todos;
}

final class TodoError extends TodoState {
  const TodoError({required this.message});
  final String message;
}

final class TodoEmpty extends TodoState {}  