import 'package:flutter_local_todos/feature/todos/domain/entities/todo.dart';

import '../../../../core/result/result.dart';

abstract interface class TodoRepository {
  Future<Result<List<Todo>>> getTodos();

  Future<Result<void>> addTodo(String title);

  Future<Result<void>> toggleTodo({
    required int id,
    required bool isCompleted,
  });

  Future<Result<void>> deleteTodo(int id);
}