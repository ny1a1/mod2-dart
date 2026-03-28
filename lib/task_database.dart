import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class TaskDatabase {
  Database? _db;

  Future<void> initDb() async {
    final dbPath = await getDatabasesPath();
    _db = await openDatabase(
      join(dbPath, 'tasks.db'),
      version: 1,
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE tasks(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            isDone INTEGER,
            createdAt TEXT
          )
        ''');
      },
    );
  }

  Future<int> addTask(String title) async {
    return await _db!.insert('tasks', {
      'title': title,
      'isDone': 0,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, dynamic>>> getAllTasks() async {
    return await _db!.query('tasks');
  }

  Future<void> toggleTask(int id, bool isDone) async {
    await _db!.update(
      'tasks',
      {'isDone': isDone ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> deleteTask(int id) async {
    await _db!.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getActiveTasks() async {
    return await _db!.query('tasks', where: 'isDone = 0');
  }
}