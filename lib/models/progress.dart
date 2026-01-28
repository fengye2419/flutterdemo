class LearningProgress {
  final String id;
  final String userId;
  final String courseId;
  final String? lessonId;
  final double completionRate; // 完成度 0.0-1.0
  final int studyDuration; // 学习时长（分钟）
  final DateTime lastStudyTime;
  final DateTime createdAt;
  final Map<String, dynamic> metadata; // 额外数据

  LearningProgress({
    required this.id,
    required this.userId,
    required this.courseId,
    this.lessonId,
    required this.completionRate,
    required this.studyDuration,
    required this.lastStudyTime,
    required this.createdAt,
    this.metadata = const {},
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'courseId': courseId,
      'lessonId': lessonId,
      'completionRate': completionRate,
      'studyDuration': studyDuration,
      'lastStudyTime': lastStudyTime.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'metadata': metadata,
    };
  }

  factory LearningProgress.fromJson(Map<String, dynamic> json) {
    return LearningProgress(
      id: json['id'] as String,
      userId: json['userId'] as String,
      courseId: json['courseId'] as String,
      lessonId: json['lessonId'] as String?,
      completionRate: (json['completionRate'] as num).toDouble(),
      studyDuration: json['studyDuration'] as int,
      lastStudyTime: DateTime.parse(json['lastStudyTime'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      metadata: json['metadata'] as Map<String, dynamic>? ?? {},
    );
  }

  LearningProgress copyWith({
    String? id,
    String? userId,
    String? courseId,
    String? lessonId,
    double? completionRate,
    int? studyDuration,
    DateTime? lastStudyTime,
    DateTime? createdAt,
    Map<String, dynamic>? metadata,
  }) {
    return LearningProgress(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      courseId: courseId ?? this.courseId,
      lessonId: lessonId ?? this.lessonId,
      completionRate: completionRate ?? this.completionRate,
      studyDuration: studyDuration ?? this.studyDuration,
      lastStudyTime: lastStudyTime ?? this.lastStudyTime,
      createdAt: createdAt ?? this.createdAt,
      metadata: metadata ?? this.metadata,
    );
  }
}

class PracticeRecord {
  final String id;
  final String userId;
  final String questionId;
  final List<String> userAnswers;
  final bool isCorrect;
  final DateTime answeredAt;
  final int timeSpent; // 答题用时（秒）

  PracticeRecord({
    required this.id,
    required this.userId,
    required this.questionId,
    required this.userAnswers,
    required this.isCorrect,
    required this.answeredAt,
    this.timeSpent = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'questionId': questionId,
      'userAnswers': userAnswers,
      'isCorrect': isCorrect,
      'answeredAt': answeredAt.toIso8601String(),
      'timeSpent': timeSpent,
    };
  }

  factory PracticeRecord.fromJson(Map<String, dynamic> json) {
    return PracticeRecord(
      id: json['id'] as String,
      userId: json['userId'] as String,
      questionId: json['questionId'] as String,
      userAnswers: (json['userAnswers'] as List<dynamic>).cast<String>(),
      isCorrect: json['isCorrect'] as bool,
      answeredAt: DateTime.parse(json['answeredAt'] as String),
      timeSpent: json['timeSpent'] as int? ?? 0,
    );
  }
}
