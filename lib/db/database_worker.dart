import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../app_model.dart';

class DatabaseWorker {
  DatabaseWorker._privateConstructor();

  static final DatabaseWorker instance = DatabaseWorker._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'courses.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE courses(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        code TEXT NOT NULL,
        instructor TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertCourse(Course course) async {
    final db = await database;

    return await db.insert(
      'courses',
      course.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Course>> getAllCourses() async {
    final db = await database;

    final List<Map<String, dynamic>> maps = await db.query('courses');

    return maps.map((map) => Course.fromMap(map)).toList();
  }

  Future<int> deleteCourse(int id) async {
    final db = await database;

    return await db.delete(
      'courses',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}