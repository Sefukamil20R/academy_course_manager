import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/course_bloc.dart';
import '../../../domain/entities/course.dart';
import '../../../domain/entities/part.dart';

class PartDetailScreen extends StatelessWidget {
  final Course course;
  final Part part;

  const PartDetailScreen({super.key, required this.course, required this.part});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(part.title),
        backgroundColor: const Color(0xFF2ECC71),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              part.title,
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2C3E50),
                  ),
            ),
            const SizedBox(height: 16),
            Text(
              'This part covers the fundamentals of ${part.title}. Watch the videos and complete the exercises to master the topic.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: const Color(0xFF2C3E50),
                  ),
            ),
            const SizedBox(height: 24),
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      '● Concept explanation (video)',
                      style: TextStyle(color: Color(0xFF2ECC71), fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '● Example formulas (interactive)',
                      style: TextStyle(color: Color(0xFF2ECC71), fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '● Easy exercise (practice)',
                      style: TextStyle(color: Color(0xFF2ECC71), fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2ECC71),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {
                  context.read<CourseBloc>().add(CompletePartEvent(course, part.id));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Part marked as completed!'),
                      backgroundColor: Color(0xFF2ECC71),
                    ),
                  );
                  Navigator.pop(context);
                },
                child: const Text(
                  'Mark as Completed',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}