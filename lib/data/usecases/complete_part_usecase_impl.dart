import '../../domain/entities/course.dart';
import '../../domain/usecases/complete_part_usecase.dart';
import '../repositories/course_repository.dart';

class CompletePartUseCaseImpl implements CompletePartUseCase {
  final CourseRepository repository;

  CompletePartUseCaseImpl(this.repository);

  @override
  void execute(Course course, String partId) {
    repository.completePart(course, partId);
  }
}