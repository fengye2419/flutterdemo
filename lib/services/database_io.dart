import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/progress.dart';
import '../models/achievement.dart';

Future<Database> initDatabase(String dbName, int version) async {
  final dbPath = await getDatabasesPath();
  final path = join(dbPath, dbName);

  return await openDatabase(
    path,
    version: version,
    onCreate: (db, version) async {
      // 创建学习进度表
      await db.execute('''
        CREATE TABLE learning_progress (
          id TEXT PRIMARY KEY,
          user_id TEXT NOT NULL,
          course_id TEXT NOT NULL,
          lesson_id TEXT,
          completion_rate REAL NOT NULL,
          study_duration INTEGER NOT NULL,
          last_study_time TEXT NOT NULL,
          created_at TEXT NOT NULL,
          metadata TEXT
        )
      ''');

      // 创建练习记录表
      await db.execute('''
        CREATE TABLE practice_records (
          id TEXT PRIMARY KEY,
          user_id TEXT NOT NULL,
          question_id TEXT NOT NULL,
          user_answers TEXT NOT NULL,
          is_correct INTEGER NOT NULL,
          answered_at TEXT NOT NULL,
          time_spent INTEGER NOT NULL
        )
      ''');

      // 创建成就表
      await db.execute('''
        CREATE TABLE achievements (
          id TEXT PRIMARY KEY,
          name TEXT NOT NULL,
          description TEXT NOT NULL,
          type TEXT NOT NULL,
          icon TEXT NOT NULL,
          target_value INTEGER NOT NULL,
          current_value INTEGER NOT NULL,
          is_unlocked INTEGER NOT NULL,
          unlocked_at TEXT
        )
      ''');
    },
  );
}

Future<void> saveProgress(Database database, LearningProgress progress) async {
  await database.insert(
    'learning_progress',
    {
      'id': progress.id,
      'user_id': progress.userId,
      'course_id': progress.courseId,
      'lesson_id': progress.lessonId,
      'completion_rate': progress.completionRate,
      'study_duration': progress.studyDuration,
      'last_study_time': progress.lastStudyTime.toIso8601String(),
      'created_at': progress.createdAt.toIso8601String(),
      'metadata': jsonEncode(progress.metadata),
    },
    conflictAlgorithm: ConflictAlgorithm.replace,
  );
}

Future<List<LearningProgress>> getProgressByUser(
  Database database,
  String userId,
) async {
  final List<Map<String, dynamic>> maps = await database.query(
    'learning_progress',
    where: 'user_id = ?',
    whereArgs: [userId],
    orderBy: 'last_study_time DESC',
  );

  return maps.map((map) {
    return LearningProgress(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      courseId: map['course_id'] as String,
      lessonId: map['lesson_id'] as String?,
      completionRate: map['completion_rate'] as double,
      studyDuration: map['study_duration'] as int,
      lastStudyTime: DateTime.parse(map['last_study_time'] as String),
      createdAt: DateTime.parse(map['created_at'] as String),
      metadata: map['metadata'] != null
          ? jsonDecode(map['metadata'] as String) as Map<String, dynamic>
          : {},
    );
  }).toList();
}

Future<LearningProgress?> getProgress(
  Database database,
  String userId,
  String courseId, [
  String? lessonId,
]) async {
  final List<Map<String, dynamic>> maps = await database.query(
    'learning_progress',
    where: lessonId != null
        ? 'user_id = ? AND course_id = ? AND lesson_id = ?'
        : 'user_id = ? AND course_id = ?',
    whereArgs: lessonId != null
        ? [userId, courseId, lessonId]
        : [userId, courseId],
    limit: 1,
  );

  if (maps.isEmpty) return null;

  final map = maps.first;
  return LearningProgress(
    id: map['id'] as String,
    userId: map['user_id'] as String,
    courseId: map['course_id'] as String,
    lessonId: map['lesson_id'] as String?,
    completionRate: map['completion_rate'] as double,
    studyDuration: map['study_duration'] as int,
    lastStudyTime: DateTime.parse(map['last_study_time'] as String),
    createdAt: DateTime.parse(map['created_at'] as String),
    metadata: map['metadata'] != null
        ? jsonDecode(map['metadata'] as String) as Map<String, dynamic>
        : {},
  );
}

Future<void> saveAchievement(Database database, Achievement achievement) async {
  await database.insert(
    'achievements',
    {
      'id': achievement.id,
      'name': achievement.name,
      'description': achievement.description,
      'type': achievement.type.name,
      'icon': achievement.icon,
      'target_value': achievement.targetValue,
      'current_value': achievement.currentValue,
      'is_unlocked': achievement.isUnlocked ? 1 : 0,
      'unlocked_at': achievement.unlockedAt?.toIso8601String(),
    },
    conflictAlgorithm: ConflictAlgorithm.replace,
  );
}

Future<List<Achievement>> getAchievements(Database database) async {
  final List<Map<String, dynamic>> maps =
      await database.query('achievements');

  return maps.map((map) {
    return Achievement(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      type: AchievementType.values.firstWhere(
        (e) => e.name == map['type'],
        orElse: () => AchievementType.studyDays,
      ),
      icon: map['icon'] as String,
      targetValue: map['target_value'] as int,
      currentValue: map['current_value'] as int,
      isUnlocked: (map['is_unlocked'] as int) == 1,
      unlockedAt: map['unlocked_at'] != null
          ? DateTime.parse(map['unlocked_at'] as String)
          : null,
    );
  }).toList();
}
