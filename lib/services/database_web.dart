// Web平台实现 - 不使用数据库
import '../models/progress.dart';
import '../models/achievement.dart';

Future<dynamic> initDatabase(String dbName, int version) async {
  return null; // Web平台返回null
}

Future<void> saveProgress(dynamic database, LearningProgress progress) async {
  // Web平台不使用此方法
}

Future<List<LearningProgress>> getProgressByUser(
  dynamic database,
  String userId,
) async {
  return []; // Web平台返回空列表
}

Future<LearningProgress?> getProgress(
  dynamic database,
  String userId,
  String courseId, [
  String? lessonId,
]) async {
  return null; // Web平台返回null
}

Future<void> saveAchievement(dynamic database, Achievement achievement) async {
  // Web平台不使用此方法
}

Future<List<Achievement>> getAchievements(dynamic database) async {
  return []; // Web平台返回空列表
}
