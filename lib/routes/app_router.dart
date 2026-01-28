import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/course/course_list_screen.dart';
import '../screens/course/course_detail_screen.dart';
import '../screens/course/lesson_screen.dart';
import '../screens/practice/practice_screen.dart';
import '../screens/practice/result_screen.dart';
import '../screens/progress/progress_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/profile/settings_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/courses',
      builder: (context, state) => const CourseListScreen(),
    ),
    GoRoute(
      path: '/course/:id',
      builder: (context, state) {
        final courseId = state.pathParameters['id']!;
        return CourseDetailScreen(courseId: courseId);
      },
    ),
    GoRoute(
      path: '/lesson/:id',
      builder: (context, state) {
        final lessonId = state.pathParameters['id']!;
        return LessonScreen(lessonId: lessonId);
      },
    ),
    GoRoute(
      path: '/practice/:lessonId',
      builder: (context, state) {
        final lessonId = state.pathParameters['lessonId']!;
        return PracticeScreen(lessonId: lessonId);
      },
    ),
    GoRoute(
      path: '/practice/result',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        if (extra == null) {
          return const Scaffold(
            body: Center(child: Text('无效的结果数据')),
          );
        }
        return ResultScreen(
          totalScore: extra['totalScore'] as int,
          totalQuestions: extra['totalQuestions'] as int,
          correctCount: extra['correctCount'] as int,
          timeSpent: extra['timeSpent'] as int,
          results: extra['results'] as Map<String, bool>,
        );
      },
    ),
    GoRoute(
      path: '/progress',
      builder: (context, state) => const ProgressScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
