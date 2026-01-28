import '../models/progress.dart';
import '../models/course.dart';
import '../utils/constants.dart';
import 'storage_service.dart';

class ProgressService {
  final StorageService _storage = StorageService();

  // 更新学习进度
  Future<void> updateProgress({
    required String userId,
    required String courseId,
    String? lessonId,
    required double completionRate,
    required int studyDuration,
  }) async {
    final existingProgress = await _storage.getProgress(userId, courseId, lessonId);

    final progress = existingProgress?.copyWith(
          completionRate: completionRate,
          studyDuration: existingProgress.studyDuration + studyDuration,
          lastStudyTime: DateTime.now(),
        ) ??
        LearningProgress(
          id: 'progress_${DateTime.now().millisecondsSinceEpoch}',
          userId: userId,
          courseId: courseId,
          lessonId: lessonId,
          completionRate: completionRate,
          studyDuration: studyDuration,
          lastStudyTime: DateTime.now(),
          createdAt: DateTime.now(),
        );

    await _storage.saveProgress(progress);

    // 更新最后学习日期
    final today = DateTime.now();
    final lastStudyDate = _storage.getString(AppConstants.keyLastStudyDate);
    
    if (lastStudyDate != null) {
      final lastDate = DateTime.parse(lastStudyDate);
      final daysDiff = today.difference(lastDate).inDays;
      
      if (daysDiff == 0) {
        // 同一天，不更新连续天数
      } else if (daysDiff == 1) {
        // 连续学习
        final currentDays = _storage.getInt(AppConstants.keyContinuousDays) ?? 0;
        await _storage.setInt(AppConstants.keyContinuousDays, currentDays + 1);
      } else {
        // 中断了，重置连续天数
        await _storage.setInt(AppConstants.keyContinuousDays, 1);
      }
    } else {
      // 第一次学习
      await _storage.setInt(AppConstants.keyContinuousDays, 1);
    }

    await _storage.setString(
      AppConstants.keyLastStudyDate,
      today.toIso8601String(),
    );
  }

  // 获取用户的所有学习进度
  Future<List<LearningProgress>> getUserProgress(String userId) async {
    return await _storage.getProgressByUser(userId);
  }

  // 获取课程的学习进度
  Future<LearningProgress?> getCourseProgress(
    String userId,
    String courseId,
  ) async {
    return await _storage.getProgress(userId, courseId);
  }

  // 获取章节的学习进度
  Future<LearningProgress?> getLessonProgress(
    String userId,
    String courseId,
    String lessonId,
  ) async {
    return await _storage.getProgress(userId, courseId, lessonId);
  }

  // 计算课程完成度
  Future<double> calculateCourseCompletion(
    String userId,
    Course course,
    int totalLessons,
  ) async {
    final progress = await getCourseProgress(userId, course.id);
    if (progress == null) return 0.0;
    return progress.completionRate;
  }

  // 获取今日学习时长
  Future<int> getTodayStudyDuration(String userId) async {
    final today = DateTime.now();
    final allProgress = await getUserProgress(userId);
    
    int totalMinutes = 0;
    for (final progress in allProgress) {
      if (progress.lastStudyTime.year == today.year &&
          progress.lastStudyTime.month == today.month &&
          progress.lastStudyTime.day == today.day) {
        // 这里简化处理，实际应该更精确地计算今日学习时长
        totalMinutes += progress.studyDuration;
      }
    }
    
    return totalMinutes;
  }

  // 获取连续学习天数
  int getContinuousDays() {
    return _storage.getInt(AppConstants.keyContinuousDays) ?? 0;
  }
}
