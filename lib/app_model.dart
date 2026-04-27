import 'package:scoped_model/scoped_model.dart';
import 'student.dart';

class Course {
  final String name;
  final String code;
  final String instructor;

  Course({
    required this.name,
    required this.code,
    required this.instructor,
  });
}

class AppModel extends Model {
  final Student student = Student(
    name: "Aleeza Huraira",
    major: "Computer Engineering",
    enrollmentDate: DateTime(2023, 9),
  );

  final List<Course> _courses = [
    Course(
      name: "Data Structures",
      code: "CS146",
      instructor: "Dr. Kim",
    ),
    Course(
      name: "Operating Systems",
      code: "CS149",
      instructor: "Prof. Patel",
    ),
  ];

  List<Course> get courses => List.unmodifiable(_courses);

  void addCourse(Course newCourse) {
    _courses.add(newCourse);
    notifyListeners();
  }
}