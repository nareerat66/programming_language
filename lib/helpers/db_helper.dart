import 'package:sqflite/sqflite.dart' as sql;
import 'package:path/path.dart' as path;

class DBHelper {
  static const String _tableName = 'user_languages';

  static Future<sql.Database> database() async {
    final dbPath = await sql.getDatabasesPath();
    return sql.openDatabase(
      path.join(dbPath, 'languages.db'),
      onCreate: (db, version) {
        return db.execute('CREATE TABLE $_tableName('
            'id TEXT PRIMARY KEY, '
            'name TEXT, '
            'creator TEXT, '
            'year INTEGER, '
            'type TEXT, '
            'description TEXT, '
            'codeSample TEXT, '
            'isFavorite INTEGER DEFAULT 0)');
      },
      version: 1,
    );
  }

  static Future<void> insert(Map<String, dynamic> data) async {
    final db = await DBHelper.database();
    await db.insert(
      _tableName,
      data,
      conflictAlgorithm: sql.ConflictAlgorithm.replace,
    );
  }

  static Future<void> update(String id, Map<String, dynamic> data) async {
    final db = await DBHelper.database();
    await db.update(
      _tableName,
      data,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<List<Map<String, dynamic>>> getData() async {
    final db = await DBHelper.database();
    return db.query(_tableName);
  }

  static Future<void> delete(String id) async {
    final db = await DBHelper.database();
    await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<void> clearAll() async {
    final db = await DBHelper.database();
    await db.delete(_tableName);
  }
}
