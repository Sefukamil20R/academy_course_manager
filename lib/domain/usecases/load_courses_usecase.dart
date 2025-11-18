import '../entities/course.dart';

abstract class LoadCoursesUseCase {
  Future<List<Course>> execute();
}