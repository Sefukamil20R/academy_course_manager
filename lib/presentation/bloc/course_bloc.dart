import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/course.dart';
import '../../domain/usecases/load_courses_usecase.dart';
import '../../domain/usecases/complete_part_usecase.dart';

// Events
abstract class CourseEvent {}

class LoadCoursesEvent extends CourseEvent {}

class CompletePartEvent extends CourseEvent {
  final Course course;
  final String partId;

  CompletePartEvent(this.course, this.partId);
}

// States
abstract class CourseState {}

class CourseInitial extends CourseState {}

class CourseLoading extends CourseState {}

class CourseLoaded extends CourseState {
  final List<Course> courses;

  CourseLoaded(this.courses);
}

class CourseError extends CourseState {
  final String message;

  CourseError(this.message);
}

// Bloc
class CourseBloc extends Bloc<CourseEvent, CourseState> {
  final LoadCoursesUseCase loadCoursesUseCase;
  final CompletePartUseCase completePartUseCase;

  CourseBloc(this.loadCoursesUseCase, this.completePartUseCase) : super(CourseInitial()) {
    on<LoadCoursesEvent>(_onLoadCourses);
    on<CompletePartEvent>(_onCompletePart);
  }

  void _onLoadCourses(LoadCoursesEvent event, Emitter<CourseState> emit) async {
    emit(CourseLoading());
    try {
      final courses = await loadCoursesUseCase.execute();
      emit(CourseLoaded(courses));
    } catch (e) {
      emit(CourseError(e.toString()));
    }
  }

  void _onCompletePart(CompletePartEvent event, Emitter<CourseState> emit) {
    if (state is CourseLoaded) {
      final currentState = state as CourseLoaded;
      completePartUseCase.execute(event.course, event.partId);
      // Since the course is mutable, we can just emit the same list, but to trigger rebuild, emit new state
      emit(CourseLoaded(currentState.courses));
    }
  }
}