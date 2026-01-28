import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../providers/course_provider.dart';
import '../../providers/progress_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/course.dart';
import '../../models/lesson.dart';
import 'lesson_screen.dart';

class CourseDetailScreen extends StatefulWidget {
  final String courseId;

  const CourseDetailScreen({
    super.key,
    required this.courseId,
  });

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CourseProvider>().selectCourse(widget.courseId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<CourseProvider>(
        builder: (context, courseProvider, child) {
          if (courseProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final course = courseProvider.selectedCourse;
          if (course == null) {
            return const Center(
              child: Text('课程不存在'),
            );
          }

          final lessons = courseProvider.lessons;

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(course.title),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Theme.of(context).colorScheme.primary,
                          Theme.of(context).colorScheme.secondary,
                        ],
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        _getCategoryIcon(course.category),
                        size: 80,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.description,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            course.rating.toStringAsFixed(1),
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(width: 24),
                          Icon(
                            Icons.people,
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${course.studentCount}人学习',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        children: course.tags.map((tag) {
                          return Chip(
                            label: Text(tag),
                            backgroundColor:
                                Theme.of(context).colorScheme.primaryContainer,
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        '课程章节',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              if (lessons.isEmpty)
                const SliverFillRemaining(
                  child: Center(
                    child: Text('暂无章节'),
                  ),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final lesson = lessons[index];
                      return _buildLessonItem(context, lesson, index + 1);
                    },
                    childCount: lessons.length,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildLessonItem(
    BuildContext context,
    Lesson lesson,
    int order,
  ) {
    return Consumer2<AuthProvider, ProgressProvider>(
      builder: (context, authProvider, progressProvider, child) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Text(
                '$order',
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(lesson.title),
            subtitle: Text(
              '${lesson.duration}分钟 · ${lesson.knowledgePoints.length}个知识点',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              context.push('/lesson/${lesson.id}');
            },
          ),
        );
      },
    );
  }

  IconData _getCategoryIcon(CourseCategory category) {
    switch (category) {
      case CourseCategory.math:
        return Icons.calculate;
      case CourseCategory.chinese:
        return Icons.menu_book;
      case CourseCategory.english:
        return Icons.language;
      case CourseCategory.science:
        return Icons.science;
      case CourseCategory.history:
        return Icons.history_edu;
      case CourseCategory.geography:
        return Icons.map;
    }
  }
}
