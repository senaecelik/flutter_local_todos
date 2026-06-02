import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/result/result.dart';
import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';

part 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit({
    required TodoRepository repository,
  })  : _repository = repository,
        super(const TodoInitial());

  final TodoRepository _repository;

  Future<void> loadTodos() async {
    emit(const TodoLoading());

    final result = await _repository.getTodos();

    switch (result) {
      case Success<List<Todo>>(:final data):
        if (data.isEmpty) {
          emit(const TodoEmpty());
          return;
        }

        emit(TodoLoaded(todos: data));

      case Failure<List<Todo>>(:final failure):
        emit(TodoError(message: failure.message));
    }
  }

  Future<void> addTodo(String title) async {
    final trimmedTitle = title.trim();

    if (trimmedTitle.isEmpty) {
      emit(const TodoError(message: 'Todo title cannot be empty.'));
      return;
    }

    final result = await _repository.addTodo(trimmedTitle);

    switch (result) {
      case Success<void>():
        await loadTodos();

      case Failure<void>(:final failure):
        emit(TodoError(message: failure.message));
    }
  }

  Future<void> toggleTodo(Todo todo) async {
    final result = await _repository.toggleTodo(
      id: todo.id,
      isCompleted: !todo.isCompleted,
    );

    switch (result) {
      case Success<void>():
        await loadTodos();

      case Failure<void>(:final failure):
        emit(TodoError(message: failure.message));
    }
  }

  Future<void> deleteTodo(int id) async {
    final result = await _repository.deleteTodo(id);

    switch (result) {
      case Success<void>():
        await loadTodos();

      case Failure<void>(:final failure):
        emit(TodoError(message: failure.message));
    }
  }
}
