import '../../domain/entities/course.dart';

class CourseModel extends Course {
  CourseModel({
    required super.id,
    required super.title,
    required super.gradeLevel,
    required super.units,
  });

  factory CourseModel.fromEntity(Course course) {
    return CourseModel(
      id: course.id,
      title: course.title,
      gradeLevel: course.gradeLevel,
      units: course.units,
    );
  }
}