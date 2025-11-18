import '../../domain/entities/course.dart';
import '../../domain/usecases/load_courses_usecase.dart';
import '../repositories/course_repository.dart';

class LoadCoursesUseCaseImpl implements LoadCoursesUseCase {
  final CourseRepository repository;

  LoadCoursesUseCaseImpl(this.repository);

  @override
  Future<List<Course>> execute() {
    return repository.getCourses();
  }
}