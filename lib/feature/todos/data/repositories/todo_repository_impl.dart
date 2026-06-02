import '../../../../core/error/app_failure.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/todo_local_data_source.dart';

class TodoRepositoryImpl implements TodoRepository {
  const TodoRepositoryImpl({
    required TodoLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  final TodoLocalDataSource _localDataSource;

  @override
  Future<Result<List<Todo>>> getTodos() async {
    try {
      final todos = await _localDataSource.getTodos();
      return Result.success(todos);
    } catch (_) {
      return Result.failure(AppFailure.database());
    }
  }

  @override
  Future<Result<void>> addTodo(String title) async {
    try {
      final trimmedTitle = title.trim();

      if (trimmedTitle.isEmpty) {
        return const Result.failure(
          AppFailure(message: 'Todo title cannot be empty.'),
        );
      }

      await _localDataSource.addTodo(trimmedTitle);
      return const Result.success(null);
    } catch (_) {
      return Result.failure(AppFailure.database());
    }
  }

  @override
  Future<Result<void>> toggleTodo({
    required int id,
    required bool isCompleted,
  }) async {
    try {
      await _localDataSource.toggleTodo(
        id: id,
        isCompleted: isCompleted,
      );

      return const Result.success(null);
    } catch (_) {
      return Result.failure(AppFailure.database());
    }
  }

  @override
  Future<Result<void>> deleteTodo(int id) async {
    try {
      await _localDataSource.deleteTodo(id);
      return const Result.success(null);
    } catch (_) {
      return Result.failure(AppFailure.database());
    }
  }
}