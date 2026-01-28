import '../models/course.dart';
import '../models/lesson.dart';
import '../models/progress.dart';
import '../models/question.dart';
import 'course_service.dart';
import 'progress_service.dart';
import 'storage_service.dart';

class RecommendationService {
  final CourseService _courseService = CourseService();
  final ProgressService _progressService = ProgressService();
  final StorageService _storage = StorageService();

  // 基于学习进度推荐课程
  Future<List<Course>> recommendCoursesByProgress(String userId) async {
    final allCourses = await _courseService.getAllCourses();
    final userProgress = await _progressService.getUserProgress(userId);

    // 获取已学习的课程ID
    final studiedCourseIds = userProgress.map((p) => p.courseId).toSet();

    // 获取未学习的课程
    final unstudiedCourses = allCourses
        .where((course) => !studiedCourseIds.contains(course.id))
        .toList();

    // 根据评分和受欢迎程度排序
    unstudiedCourses.sort((a, b) {
      final scoreA = a.rating * 0.6 + (a.studentCount / 1000) * 0.4;
      final scoreB = b.rating * 0.6 + (b.studentCount / 1000) * 0.4;
      return scoreB.compareTo(scoreA);
    });

    return unstudiedCourses.take(5).toList();
  }

  // 基于薄弱知识点推荐
  Future<List<Course>> recommendCoursesByWeakPoints(String userId) async {
    // 获取用户的错题记录
    final wrongAnswers = await _getWrongAnswers(userId);
    
    // 分析薄弱知识点
    final weakKnowledgePoints = <String, int>{};
    for (final record in wrongAnswers) {
      // 这里简化处理，实际应该从题目中获取知识点
      weakKnowledgePoints['薄弱知识点'] = 
          (weakKnowledgePoints['薄弱知识点'] ?? 0) + 1;
    }

    // 推荐相关课程
    final allCourses = await _courseService.getAllCourses();
    return allCourses.take(3).toList(); // 简化实现
  }

  // 推荐学习路径
  Future<List<Lesson>> recommendLearningPath(
    String userId,
    String courseId,
  ) async {
    final lessons = await _courseService.getLessonsByCourseId(courseId);
    final progress = await _progressService.getCourseProgress(userId, courseId);

    // 如果还没有进度，推荐第一个章节
    if (progress == null || progress.completionRate == 0) {
      return lessons.take(1).toList();
    }

    // 找到下一个未完成的章节
    final completedLessons = lessons
        .where((lesson) =>
            progress.completionRate >= (lesson.order / lessons.length))
        .toList();

    if (completedLessons.length < lessons.length) {
      final nextLesson = lessons[completedLessons.length];
      return [nextLesson];
    }

    // 所有章节都完成了，推荐复习
    return lessons.take(1).toList();
  }

  // 获取错题记录（简化实现）
  Future<List<Map<String, dynamic>>> _getWrongAnswers(String userId) async {
    // 这里应该从数据库查询错题记录
    // 简化实现，返回空列表
    return [];
  }

  // 智能推荐练习题目
  Future<List<Question>> recommendPracticeQuestions(
    String userId,
    String courseId,
  ) async {
    final lessons = await _courseService.getLessonsByCourseId(courseId);
    final progress = await _progressService.getCourseProgress(userId, courseId);

    // 推荐当前学习章节的题目
    if (progress != null && progress.completionRate < 1.0) {
      final currentLessonIndex = (progress.completionRate * lessons.length).floor();
      if (currentLessonIndex < lessons.length) {
        final currentLesson = lessons[currentLessonIndex];
        return await _courseService.getQuestionsByLessonId(currentLesson.id);
      }
    }

    // 如果没有进度，推荐第一个章节的题目
    if (lessons.isNotEmpty) {
      return await _courseService.getQuestionsByLessonId(lessons.first.id);
    }

    return [];
  }

  // 根据难度自适应推荐
  Future<List<Question>> recommendQuestionsByDifficulty(
    String userId,
    String courseId,
    String currentDifficulty,
  ) async {
    final allQuestions = await recommendPracticeQuestions(userId, courseId);
    
    // 根据当前难度筛选题目
    // 这里简化实现，实际应该更智能地分析用户能力
    return allQuestions.take(5).toList();
  }
}
