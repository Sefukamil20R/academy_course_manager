import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/course.dart';
import '../repositories/course_repository.dart';
import 'mock_course_data.dart';

class CourseRepositoryImpl implements CourseRepository {
  static const String _completedPartsKey = 'completed_parts';

  @override
  Future<List<Course>> getCourses() async {
    final courses = MockCourseData.getCourses();
    await _loadCompletedParts(courses);
    return courses;
  }

  @override
  void completePart(Course course, String partId) {
    for (var unit in course.units) {
      for (var part in unit.parts) {
        if (part.id == partId) {
          part.isCompleted = true;
          _saveCompletedParts(course);
          return;
        }
      }
    }
  }

  Future<void> _loadCompletedParts(List<Course> courses) async {
    final prefs = await SharedPreferences.getInstance();
    final completedParts = prefs.getStringList(_completedPartsKey) ?? [];
    for (var course in courses) {
      for (var unit in course.units) {
        for (var part in unit.parts) {
          if (completedParts.contains(part.id)) {
            part.isCompleted = true;
          }
        }
      }
    }
  }

  void _saveCompletedParts(Course course) async {
    final prefs = await SharedPreferences.getInstance();
    final completedParts = <String>[];
    for (var unit in course.units) {
      for (var part in unit.parts) {
        if (part.isCompleted) {
          completedParts.add(part.id);
        }
      }
    }
    await prefs.setStringList(_completedPartsKey, completedParts);
  }
}