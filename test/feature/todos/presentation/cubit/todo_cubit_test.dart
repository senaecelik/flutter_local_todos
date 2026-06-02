import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_local_todos/core/error/app_failure.dart';
import 'package:flutter_local_todos/core/result/result.dart';
import 'package:flutter_local_todos/feature/todos/domain/entities/todo.dart';
import 'package:flutter_local_todos/feature/todos/domain/repositories/todo_repository.dart';
import 'package:flutter_local_todos/feature/todos/presentation/cubit/todo_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTodoRepository extends Mock implements TodoRepository {}

void main() {
  late MockTodoRepository repository;

  final now = DateTime(2026, 6, 1);

  final tTodo = Todo(
    id: 1,
    title: 'Buy milk',
    isCompleted: false,
    createdAt: now,
    updatedAt: now,
  );

  final tTodos = [tTodo];

  setUp(() {
    repository = MockTodoRepository();
  });

  TodoCubit buildCubit() => TodoCubit(repository: repository);

  group('loadTodos', () {
    blocTest<TodoCubit, TodoState>(
      'emits [Loading, Loaded] on success',
      build: () {
        when(() => repository.getTodos())
            .thenAnswer((_) async => Result.success(tTodos));
        return buildCubit();
      },
      act: (c) => c.loadTodos(),
      expect: () => [
        const TodoLoading(),
        TodoLoaded(todos: tTodos),
      ],
    );

    blocTest<TodoCubit, TodoState>(
      'emits [Loading, Empty] when list is empty',
      build: () {
        when(() => repository.getTodos())
            .thenAnswer((_) async => const Result.success([]));
        return buildCubit();
      },
      act: (c) => c.loadTodos(),
      expect: () => [
        const TodoLoading(),
        const TodoEmpty(),
      ],
    );

    blocTest<TodoCubit, TodoState>(
      'emits [Loading, Error] on failure',
      build: () {
        when(() => repository.getTodos()).thenAnswer(
          (_) async => Result.failure(AppFailure.database()),
        );
        return buildCubit();
      },
      act: (c) => c.loadTodos(),
      expect: () => [
        const TodoLoading(),
        const TodoError(message: 'Database error'),
      ],
    );
  });

  group('addTodo', () {
    blocTest<TodoCubit, TodoState>(
      'emits [Error] immediately when title is blank',
      build: buildCubit,
      act: (c) => c.addTodo('   '),
      expect: () => [
        const TodoError(message: 'Todo title cannot be empty.'),
      ],
      verify: (_) => verifyNever(() => repository.addTodo(any())),
    );

    blocTest<TodoCubit, TodoState>(
      'calls repository then reloads on success',
      build: () {
        when(() => repository.addTodo(any()))
            .thenAnswer((_) async => const Result.success(null));
        when(() => repository.getTodos())
            .thenAnswer((_) async => Result.success(tTodos));
        return buildCubit();
      },
      act: (c) => c.addTodo('Buy milk'),
      expect: () => [
        const TodoLoading(),
        TodoLoaded(todos: tTodos),
      ],
      verify: (_) => verify(() => repository.addTodo('Buy milk')).called(1),
    );
  });

  group('deleteTodo', () {
    blocTest<TodoCubit, TodoState>(
      'emits [Loading, Loaded] on success',
      build: () {
        when(() => repository.deleteTodo(any()))
            .thenAnswer((_) async => const Result.success(null));
        when(() => repository.getTodos())
            .thenAnswer((_) async => Result.success(tTodos));
        return buildCubit();
      },
      act: (c) => c.deleteTodo(1),
      expect: () => [
        const TodoLoading(),
        TodoLoaded(todos: tTodos),
      ],
      verify: (_) => verify(() => repository.deleteTodo(1)).called(1),
    );
  });

  group('toggleTodo', () {
    blocTest<TodoCubit, TodoState>(
      'calls toggleTodo with inverted isCompleted then reloads',
      build: () {
        when(
          () => repository.toggleTodo(
            id: any(named: 'id'),
            isCompleted: any(named: 'isCompleted'),
          ),
        ).thenAnswer((_) async => const Result.success(null));
        when(() => repository.getTodos())
            .thenAnswer((_) async => Result.success(tTodos));
        return buildCubit();
      },
      act: (c) => c.toggleTodo(tTodo),
      expect: () => [
        const TodoLoading(),
        TodoLoaded(todos: tTodos),
      ],
      verify: (_) => verify(
        () => repository.toggleTodo(id: 1, isCompleted: true),
      ).called(1),
    );
  });
}
