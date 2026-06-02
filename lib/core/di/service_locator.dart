import 'package:flutter_local_todos/feature/todos/data/datasources/todo_local_data_source.dart';
import 'package:flutter_local_todos/feature/todos/data/repositories/todo_repository_impl.dart';
import 'package:flutter_local_todos/feature/todos/domain/repositories/todo_repository.dart';
import 'package:flutter_local_todos/feature/todos/presentation/cubit/todo_cubit.dart';
import 'package:get_it/get_it.dart';

import '../database/app_database.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  getIt
    ..registerLazySingleton<AppDatabase>(
      AppDatabase.new,
    )
    ..registerLazySingleton<TodoLocalDataSource>(
      () => TodoLocalDataSource(
        database: getIt<AppDatabase>(),
      ),
    )
    ..registerLazySingleton<TodoRepository>(
      () => TodoRepositoryImpl(
        localDataSource: getIt<TodoLocalDataSource>(),
      ),
    )
    ..registerFactory<TodoCubit>(
      () => TodoCubit(
        repository: getIt<TodoRepository>(),
      ),
    );
}