import '../../domain/entities/course.dart';

abstract class CourseRepository {
  Future<List<Course>> getCourses();
  void completePart(Course course, String partId);
}