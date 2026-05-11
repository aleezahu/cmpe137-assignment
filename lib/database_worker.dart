import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'app_model.dart';

class DatabaseWorker {
  DatabaseWorker._privateConstructor();

  static final DatabaseWorker instance =
      DatabaseWorker._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'courses.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE courses(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            code TEXT NOT NULL,
            instructor TEXT NOT NULL
          )
        ''');
      },
    );
  }

  // 🔥 READ ALL COURSES
  Future<List<Course>> getAllCourses() async {
    final db = await database;
    final maps = await db.query('courses');

    return maps.map((map) => Course.fromMap(map)).toList();
  }

  // 🔥 INSERT COURSE
  Future<void> insertCourse(Course course) async {
    final db = await database;

    await db.insert(
      'courses',
      course.toMap()..remove('id'),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // 🔥 DELETE COURSE
  Future<void> deleteCourse(int id) async {
    final db = await database;

    await db.delete(
      'courses',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}