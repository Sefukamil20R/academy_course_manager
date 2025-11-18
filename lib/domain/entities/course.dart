import 'unit.dart';

class Course {
  final String id;
  final String title;
  final String gradeLevel;
  final List<Unit> units;

  Course({
    required this.id,
    required this.title,
    required this.gradeLevel,
    required this.units,
  });

  int get totalParts => units.expand((unit) => unit.parts).length;

  int get completedParts => units.expand((unit) => unit.parts).where((part) => part.isCompleted).length;

  double get progress => totalParts == 0 ? 0 : (completedParts / totalParts) * 100;
}