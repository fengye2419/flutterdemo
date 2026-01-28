import 'package:flutter/foundation.dart';
import '../models/progress.dart';
import '../models/course.dart';
import '../services/progress_service.dart';

class ProgressProvider with ChangeNotifier {
  final ProgressService _progressService = ProgressService();
  
  List<LearningProgress> _progressList = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<LearningProgress> get progressList => _progressList;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadUserProgress(String userId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _progressList = await _progressService.getUserProgress(userId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = '加载学习进度失败: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateProgress({
    required String userId,
    required String courseId,
    String? lessonId,
    required double completionRate,
    required int studyDuration,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _progressService.updateProgress(
        userId: userId,
        courseId: courseId,
        lessonId: lessonId,
        completionRate: completionRate,
        studyDuration: studyDuration,
      );
      
      // 重新加载进度
      await loadUserProgress(userId);
    } catch (e) {
      _errorMessage = '更新学习进度失败: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<LearningProgress?> getCourseProgress(
    String userId,
    String courseId,
  ) async {
    try {
      return await _progressService.getCourseProgress(userId, courseId);
    } catch (e) {
      _errorMessage = '获取课程进度失败: $e';
      notifyListeners();
      return null;
    }
  }

  Future<int> getTodayStudyDuration(String userId) async {
    try {
      return await _progressService.getTodayStudyDuration(userId);
    } catch (e) {
      return 0;
    }
  }

  int getContinuousDays() {
    return _progressService.getContinuousDays();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
