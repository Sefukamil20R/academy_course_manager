import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/course_bloc.dart';
import '../../../domain/entities/course.dart';

class CourseDetailScreen extends StatelessWidget {
  final Course course;

  const CourseDetailScreen({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Hero(
          tag: 'course_title_${course.id}',
          child: Text(course.title),
        ),
        backgroundColor: const Color(0xFF2ECC71),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: course.progress / 100),
              duration: const Duration(seconds: 1),
              builder: (context, value, child) {
                return SizedBox(
                  height: 12,
                  child: LinearProgressIndicator(
                    value: value,
                    backgroundColor: Colors.grey[300],
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF2ECC71)),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                '${course.progress.toStringAsFixed(1)}%',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: const Color(0xFF2C3E50),
                    ),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: course.units.length,
                itemBuilder: (context, index) {
                  final unit = course.units[index];
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ExpansionTile(
                      title: Text(
                        unit.title,
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF2C3E50),
                            ),
                      ),
                      children: unit.parts.map((part) {
                        return ListTile(
                          title: Text(
                            part.title,
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: const Color(0xFF2C3E50),
                                ),
                          ),
                          trailing: Chip(
                            label: const Text('Start'),
                            backgroundColor: const Color(0xFF2ECC71),
                            labelStyle: const TextStyle(color: Colors.white),
                          ),
                          onTap: () {
                            Navigator.pushNamed(context, '/part_detail', arguments: {'course': course, 'part': part});
                          },
                        );
                      }).toList(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}