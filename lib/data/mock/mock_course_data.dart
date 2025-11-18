import '../../domain/entities/course.dart';
import '../../domain/entities/unit.dart';
import '../../domain/entities/part.dart';

class MockCourseData {
  static List<Course> getCourses() {
    return [
      Course(
        id: '1',
        title: 'Physics Fundamentals',
        gradeLevel: 'Grade 10',
        units: [
          Unit(
            id: 'u1',
            title: 'Mechanics',
            parts: [
              Part(id: 'p1', title: 'Motion'),
              Part(id: 'p2', title: 'Forces'),
              Part(id: 'p3', title: 'Energy'),
            ],
          ),
          Unit(
            id: 'u2',
            title: 'Electricity',
            parts: [
              Part(id: 'p4', title: 'Circuits'),
              Part(id: 'p5', title: 'Magnetism'),
            ],
          ),
        ],
      ),
      Course(
        id: '2',
        title: 'Chemistry Basics',
        gradeLevel: 'Grade 11',
        units: [
          Unit(
            id: 'u3',
            title: 'Atomic Structure',
            parts: [
              Part(id: 'p6', title: 'Atoms'),
              Part(id: 'p7', title: 'Molecules'),
            ],
          ),
        ],
      ),
      Course(
        id: '3',
        title: 'Biology Essentials',
        gradeLevel: 'Grade 12',
        units: [
          Unit(
            id: 'u4',
            title: 'Cell Biology',
            parts: [
              Part(id: 'p8', title: 'Cell Structure'),
              Part(id: 'p9', title: 'Cell Functions'),
            ],
          ),
        ],
      ),
    ];
  }
}