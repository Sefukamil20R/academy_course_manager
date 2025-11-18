import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'data/mock/course_repository_impl.dart';
import 'data/usecases/load_courses_usecase_impl.dart';
import 'data/usecases/complete_part_usecase_impl.dart';
import 'presentation/bloc/course_bloc.dart';
import 'presentation/screens/course_list/course_list_screen.dart';
import 'presentation/screens/course_detail/course_detail_screen.dart';
import 'presentation/screens/part_detail/part_detail_screen.dart';
import 'domain/entities/course.dart';
import 'domain/entities/part.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    final courseRepository = CourseRepositoryImpl();
    final loadCoursesUseCase = LoadCoursesUseCaseImpl(courseRepository);
    final completePartUseCase = CompletePartUseCaseImpl(courseRepository);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => CourseBloc(loadCoursesUseCase, completePartUseCase)..add(LoadCoursesEvent()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Fayida Academy',
        theme: ThemeData(
          primaryColor: const Color(0xFF2ECC71),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2ECC71),
            primary: const Color(0xFF2ECC71),
            secondary: const Color(0xFF27AE60),
          ),
          scaffoldBackgroundColor: const Color(0xFFF7F9F9),
          textTheme: GoogleFonts.poppinsTextTheme(),
          useMaterial3: true,
          cardTheme: const CardTheme(
            color: Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2ECC71),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          pageTransitionsTheme: const PageTransitionsTheme(
            builders: {
              TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
              TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
            },
          ),
        ),
        darkTheme: ThemeData(
          primaryColor: const Color(0xFF2ECC71),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2ECC71),
            primary: const Color(0xFF2ECC71),
            secondary: const Color(0xFF27AE60),
            brightness: Brightness.dark,
          ),
          scaffoldBackgroundColor: const Color(0xFF121212),
          textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
          useMaterial3: true,
          cardTheme: const CardTheme(
            color: Color(0xFF1E1E1E),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2ECC71),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          pageTransitionsTheme: const PageTransitionsTheme(
            builders: {
              TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
              TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
            },
          ),
        ),
        themeMode: _themeMode,
        initialRoute: '/',
        routes: {
          '/': (context) => CourseListScreen(onThemeToggle: _toggleTheme),
          '/course_detail': (context) {
            final course = ModalRoute.of(context)!.settings.arguments as Course;
            return CourseDetailScreen(course: course);
          },
          '/part_detail': (context) {
            final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
            final course = args['course'] as Course;
            final part = args['part'] as Part;
            return PartDetailScreen(course: course, part: part);
          },
        },
      ),
    );
  }
}
