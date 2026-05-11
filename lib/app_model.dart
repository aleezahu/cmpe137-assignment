import 'package:scoped_model/scoped_model.dart';
import 'student.dart';
import 'db/database_worker.dart';

class Course {
  final int? id;
  final String name;
  final String code;
  final String instructor;

  Course({
    this.id,
    required this.name,
    required this.code,
    required this.instructor,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'instructor': instructor,
    };
  }

  factory Course.fromMap(Map<String, dynamic> map) {
    return Course(
      id: map['id'],
      name: map['name'],
      code: map['code'],
      instructor: map['instructor'],
    );
  }
}

class AppModel extends Model {
  final Student student = Student(
    name: "Aleeza Huraira",
    major: "Computer Engineering",
    enrollmentDate: DateTime(2023, 9),
  );

  final List<Course> _courses = [];

  List<Course> get courses => List.unmodifiable(_courses);

  Future<void> loadCourses() async {
    _courses.clear();
    _courses.addAll(await DatabaseWorker.instance.getAllCourses());
    notifyListeners();
  }

  Future<void> addCourse(Course newCourse) async {
    await DatabaseWorker.instance.insertCourse(newCourse);
    await loadCourses();
  }

  Future<void> deleteCourse(Course course) async {
    if (course.id != null) {
      await DatabaseWorker.instance.deleteCourse(course.id!);
      await loadCourses();
    }
  }
}