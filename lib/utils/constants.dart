class AppConstants {
  // 应用信息
  static const String appName = '个性化学习平台';
  static const String appVersion = '1.0.0';

  // 数据库
  static const String dbName = 'learning_platform.db';
  static const int dbVersion = 1;

  // SharedPreferences keys
  static const String keyUserId = 'user_id';
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyThemeMode = 'theme_mode';
  static const String keyLastStudyDate = 'last_study_date';
  static const String keyContinuousDays = 'continuous_days';

  // 学习相关
  static const int minStudyDuration = 5; // 最小学习时长（分钟）
  static const int maxStudyDuration = 120; // 最大学习时长（分钟）
  static const int dailyGoalMinutes = 30; // 每日学习目标（分钟）

  // 成就相关
  static const int achievementStudyDays7 = 7;
  static const int achievementStudyDays30 = 30;
  static const int achievementStudyDays100 = 100;
  static const int achievementContinuousDays7 = 7;
  static const int achievementContinuousDays30 = 30;
}
