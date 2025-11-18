import '../../domain/entities/course.dart';

abstract class CompletePartUseCase {
  void execute(Course course, String partId);
}