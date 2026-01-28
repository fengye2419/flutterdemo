import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../models/progress.dart';
import '../models/achievement.dart';
import '../utils/constants.dart';

// 条件导入：只在非Web平台导入sqflite
import 'database_stub.dart'
    if (dart.library.io) 'database_io.dart'
    if (dart.library.html) 'database_web.dart' as db;

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  dynamic _database;
  SharedPreferences? _prefs;
  final bool _isWeb = kIsWeb;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    if (!_isWeb) {
      // 只在非Web平台初始化数据库
      _database = await db.initDatabase(AppConstants.dbName, AppConstants.dbVersion);
    }
  }

  // ========== SharedPreferences 操作 ==========

  Future<bool> setString(String key, String value) async {
    return await _prefs?.setString(key, value) ?? false;
  }

  String? getString(String key) {
    return _prefs?.getString(key);
  }

  Future<bool> setBool(String key, bool value) async {
    return await _prefs?.setBool(key, value) ?? false;
  }

  bool? getBool(String key) {
    return _prefs?.getBool(key);
  }

  Future<bool> setInt(String key, int value) async {
    return await _prefs?.setInt(key, value) ?? false;
  }

  int? getInt(String key) {
    return _prefs?.getInt(key);
  }

  Future<bool> remove(String key) async {
    return await _prefs?.remove(key) ?? false;
  }

  // ========== 用户相关 ==========

  Future<bool> saveUser(User user) async {
    return await setString('user_${user.id}', jsonEncode(user.toJson()));
  }

  User? getUser(String userId) {
    final userJson = getString('user_$userId');
    if (userJson == null) return null;
    return User.fromJson(jsonDecode(userJson));
  }

  // ========== 学习进度相关 ==========

  Future<void> saveProgress(LearningProgress progress) async {
    if (_isWeb || _database == null) {
      // Web平台使用SharedPreferences
      final key = 'progress_${progress.userId}_${progress.courseId}_${progress.lessonId ?? ''}';
      await setString(key, jsonEncode(progress.toJson()));
      return;
    }

    // 移动平台使用SQLite
    await db.saveProgress(_database, progress);
  }

  Future<List<LearningProgress>> getProgressByUser(String userId) async {
    if (_isWeb || _database == null) {
      // Web平台从SharedPreferences读取
      final keys = _prefs?.getKeys() ?? {};
      final progressList = <LearningProgress>[];
      
      for (final key in keys) {
        if (key.startsWith('progress_$userId')) {
          final jsonStr = getString(key);
          if (jsonStr != null) {
            try {
              progressList.add(LearningProgress.fromJson(jsonDecode(jsonStr)));
            } catch (e) {
              // 忽略解析错误
            }
          }
        }
      }
      
      progressList.sort((a, b) => b.lastStudyTime.compareTo(a.lastStudyTime));
      return progressList;
    }

    // 移动平台从SQLite读取
    return await db.getProgressByUser(_database, userId);
  }

  Future<LearningProgress?> getProgress(
    String userId,
    String courseId, [
    String? lessonId,
  ]) async {
    if (_isWeb || _database == null) {
      // Web平台从SharedPreferences读取
      final key = 'progress_${userId}_${courseId}_${lessonId ?? ''}';
      final jsonStr = getString(key);
      if (jsonStr == null) return null;
      try {
        return LearningProgress.fromJson(jsonDecode(jsonStr));
      } catch (e) {
        return null;
      }
    }

    // 移动平台从SQLite读取
    return await db.getProgress(_database, userId, courseId, lessonId);
  }

  // ========== 成就相关 ==========

  Future<void> saveAchievement(Achievement achievement) async {
    if (_isWeb || _database == null) {
      // Web平台使用SharedPreferences
      final key = 'achievement_${achievement.id}';
      await setString(key, jsonEncode(achievement.toJson()));
      return;
    }

    // 移动平台使用SQLite
    await db.saveAchievement(_database, achievement);
  }

  Future<List<Achievement>> getAchievements(String userId) async {
    if (_isWeb || _database == null) {
      // Web平台从SharedPreferences读取
      final keys = _prefs?.getKeys() ?? {};
      final achievements = <Achievement>[];
      
      for (final key in keys) {
        if (key.startsWith('achievement_')) {
          final jsonStr = getString(key);
          if (jsonStr != null) {
            try {
              achievements.add(Achievement.fromJson(jsonDecode(jsonStr)));
            } catch (e) {
              // 忽略解析错误
            }
          }
        }
      }
      
      return achievements;
    }

    // 移动平台从SQLite读取
    return await db.getAchievements(_database);
  }
}
