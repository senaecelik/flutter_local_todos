import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_todos/feature/todos/domain/entities/todo.dart';
import 'package:flutter_local_todos/feature/todos/presentation/cubit/todo_cubit.dart';
import 'package:flutter_local_todos/feature/todos/presentation/pages/todo_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTodoCubit extends MockCubit<TodoState> implements TodoCubit {}

void main() {
  late MockTodoCubit cubit;

  final now = DateTime(2026, 6, 1);

  final tTodos = [
    Todo(
      id: 1,
      title: 'Buy groceries',
      isCompleted: false,
      createdAt: now,
      updatedAt: now,
    ),
    Todo(
      id: 2,
      title: 'Write tests',
      isCompleted: true,
      createdAt: now,
      updatedAt: now,
    ),
  ];

  setUp(() {
    cubit = MockTodoCubit();
  });

  Widget buildSubject() {
    return MaterialApp(
      home: BlocProvider<TodoCubit>.value(
        value: cubit,
        child: const TodoPage(),
      ),
    );
  }

  group('TodoPage', () {
    testWidgets('shows loading indicator for TodoLoading state',
        (tester) async {
      whenListen(
        cubit,
        Stream<TodoState>.fromIterable([const TodoLoading()]),
        initialState: const TodoLoading(),
      );

      await tester.pumpWidget(buildSubject());

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows loading indicator for TodoInitial state',
        (tester) async {
      whenListen(
        cubit,
        Stream<TodoState>.fromIterable([const TodoInitial()]),
        initialState: const TodoInitial(),
      );

      await tester.pumpWidget(buildSubject());

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows empty view for TodoEmpty state', (tester) async {
      whenListen(
        cubit,
        Stream<TodoState>.fromIterable([const TodoEmpty()]),
        initialState: const TodoEmpty(),
      );

      await tester.pumpWidget(buildSubject());

      expect(find.text('Nothing here yet'), findsOneWidget);
      expect(find.text('Add your first todo above'), findsOneWidget);
    });

    testWidgets('shows todo titles for TodoLoaded state', (tester) async {
      whenListen(
        cubit,
        Stream<TodoState>.fromIterable([TodoLoaded(todos: tTodos)]),
        initialState: TodoLoaded(todos: tTodos),
      );

      await tester.pumpWidget(buildSubject());

      expect(find.text('Buy groceries'), findsOneWidget);
      expect(find.text('Write tests'), findsOneWidget);
    });

    testWidgets('shows pending count in app bar for TodoLoaded state',
        (tester) async {
      whenListen(
        cubit,
        Stream<TodoState>.fromIterable([TodoLoaded(todos: tTodos)]),
        initialState: TodoLoaded(todos: tTodos),
      );

      await tester.pumpWidget(buildSubject());

      expect(find.text('1 left'), findsOneWidget);
    });

    testWidgets('shows error message for TodoError state', (tester) async {
      const errorMessage = 'Database error';
      whenListen(
        cubit,
        Stream<TodoState>.fromIterable([
          const TodoError(message: errorMessage),
        ]),
        initialState: const TodoError(message: errorMessage),
      );

      await tester.pumpWidget(buildSubject());

      expect(find.text(errorMessage), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('calls loadTodos when retry button is tapped', (tester) async {
      whenListen(
        cubit,
        Stream<TodoState>.fromIterable([
          const TodoError(message: 'Database error'),
        ]),
        initialState: const TodoError(message: 'Database error'),
      );
      when(() => cubit.loadTodos()).thenAnswer((_) async {});

      await tester.pumpWidget(buildSubject());
      await tester.tap(find.text('Try again'));

      verify(() => cubit.loadTodos()).called(1);
    });
  });
}
