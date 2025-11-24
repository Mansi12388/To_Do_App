import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class TodoDatabase {
  // Create or open the database
  Future<Database> createDB() async {
    Database db = await openDatabase(
      join(await getDatabasesPath(), "TodoDB.db"),
      version: 1,
      onCreate: (db, version) {
         db.execute('''
          CREATE TABLE Todo (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            description TEXT,
            date TEXT
          )
        ''');
      },
    );
    return db;
  }

  // Fetch all todo items
  Future<List<Map<String, dynamic>>> getTodoItems() async {
    Database localDb = await createDB();
    List<Map<String, dynamic>> list = await localDb.query("Todo");
    return list;
  }

  // Insert a new todo item
  Future<void> insertTodoItem(Map<String, dynamic> obj) async {
    Database localDb = await createDB();
    await localDb.insert(
      "Todo",
      obj,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Update a todo item
  Future<void> updateTodoItem(Map<String, dynamic> obj) async {
    Database localDb = await createDB();
    await localDb.update(
      "Todo",
      obj,
      where: "id =?",
      whereArgs: [obj['id']],
    );
  }

  // Delete a todo item
  Future<void> deleteTodoItem(int index) async {
    Database localDb = await createDB();
    await localDb.delete(
      "Todo",
      where: "id = ?",
      whereArgs: [index],
    );
  }
}
