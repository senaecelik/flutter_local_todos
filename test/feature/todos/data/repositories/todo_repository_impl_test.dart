import 'package:flutter_local_todos/core/result/result.dart';
import 'package:flutter_local_todos/feature/todos/data/datasources/todo_local_data_source.dart';
import 'package:flutter_local_todos/feature/todos/data/repositories/todo_repository_impl.dart';
import 'package:flutter_local_todos/feature/todos/domain/entities/todo.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTodoLocalDataSource extends Mock implements TodoLocalDataSource {}

void main() {
  late MockTodoLocalDataSource dataSource;
  late TodoRepositoryImpl repository;

  final now = DateTime(2026, 6, 1);

  final tTodo = Todo(
    id: 1,
    title: 'Buy milk',
    isCompleted: false,
    createdAt: now,
    updatedAt: now,
  );

  setUp(() {
    dataSource = MockTodoLocalDataSource();
    repository = TodoRepositoryImpl(localDataSource: dataSource);
  });

  group('getTodos', () {
    test('returns Success with todo list', () async {
      when(() => dataSource.getTodos()).thenAnswer((_) async => [tTodo]);

      final result = await repository.getTodos();

      expect(result, isA<Success<List<Todo>>>());
      expect((result as Success).data, [tTodo]);
      verify(() => dataSource.getTodos()).called(1);
    });

    test('returns Failure when data source throws', () async {
      when(() => dataSource.getTodos()).thenThrow(Exception('db error'));

      final result = await repository.getTodos();

      expect(result, isA<Failure<List<Todo>>>());
    });
  });

  group('addTodo', () {
    test('returns Success on valid title', () async {
      when(() => dataSource.addTodo(any())).thenAnswer((_) async {});

      final result = await repository.addTodo('Buy milk');

      expect(result, isA<Success<void>>());
      verify(() => dataSource.addTodo('Buy milk')).called(1);
    });

    test('returns Failure and never calls data source when title is blank',
        () async {
      final result = await repository.addTodo('   ');

      expect(result, isA<Failure<void>>());
      expect(
        (result as Failure).failure.message,
        'Todo title cannot be empty.',
      );
      verifyNever(() => dataSource.addTodo(any()));
    });

    test('returns Failure when data source throws', () async {
      when(() => dataSource.addTodo(any())).thenThrow(Exception());

      final result = await repository.addTodo('Test');

      expect(result, isA<Failure<void>>());
    });
  });

  group('deleteTodo', () {
    test('returns Success', () async {
      when(() => dataSource.deleteTodo(any())).thenAnswer((_) async {});

      final result = await repository.deleteTodo(1);

      expect(result, isA<Success<void>>());
      verify(() => dataSource.deleteTodo(1)).called(1);
    });

    test('returns Failure when data source throws', () async {
      when(() => dataSource.deleteTodo(any())).thenThrow(Exception());

      final result = await repository.deleteTodo(1);

      expect(result, isA<Failure<void>>());
    });
  });

  group('toggleTodo', () {
    test('returns Success', () async {
      when(
        () => dataSource.toggleTodo(
          id: any(named: 'id'),
          isCompleted: any(named: 'isCompleted'),
        ),
      ).thenAnswer((_) async {});

      final result = await repository.toggleTodo(id: 1, isCompleted: true);

      expect(result, isA<Success<void>>());
      verify(
        () => dataSource.toggleTodo(id: 1, isCompleted: true),
      ).called(1);
    });

    test('returns Failure when data source throws', () async {
      when(
        () => dataSource.toggleTodo(
          id: any(named: 'id'),
          isCompleted: any(named: 'isCompleted'),
        ),
      ).thenThrow(Exception());

      final result = await repository.toggleTodo(id: 1, isCompleted: false);

      expect(result, isA<Failure<void>>());
    });
  });
}
