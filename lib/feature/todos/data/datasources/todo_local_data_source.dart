import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/todo.dart';

class TodoLocalDataSource {
  const TodoLocalDataSource({
    required AppDatabase database,
  }) : _database = database;

  final AppDatabase _database;

  Future<List<Todo>> getTodos() async {
    final query = _database.select(_database.todoItems)
      ..orderBy([
        (table) => OrderingTerm.desc(table.createdAt),
      ]);

    final items = await query.get();

    return items.map((item) => item.toEntity()).toList();
  }

  Future<void> addTodo(String title) async {
    final now = DateTime.now();

    await _database.into(_database.todoItems).insert(
          TodoItemsCompanion.insert(
            title: title.trim(),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> toggleTodo({
    required int id,
    required bool isCompleted,
  }) async {
    await (_database.update(_database.todoItems)
          ..where((table) => table.id.equals(id)))
        .write(
      TodoItemsCompanion(
        isCompleted: Value(isCompleted),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> deleteTodo(int id) async {
    await (_database.delete(_database.todoItems)
          ..where((table) => table.id.equals(id)))
        .go();
  }
}

extension TodoItemMapper on TodoItem {
  Todo toEntity() {
    return Todo(
      id: id,
      title: title,
      isCompleted: isCompleted,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}