enum AchievementType {
  studyDays, // 学习天数
  courseCompletion, // 课程完成
  practiceMaster, // 练习达人
  perfectScore, // 满分成就
  continuousLearning, // 连续学习
  knowledgeMaster, // 知识点掌握
}

class Achievement {
  final String id;
  final String name;
  final String description;
  final AchievementType type;
  final String icon; // 图标名称或路径
  final int targetValue; // 目标值
  final int currentValue; // 当前值
  final bool isUnlocked; // 是否已解锁
  final DateTime? unlockedAt; // 解锁时间

  Achievement({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.icon,
    required this.targetValue,
    this.currentValue = 0,
    this.isUnlocked = false,
    this.unlockedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'type': type.name,
      'icon': icon,
      'targetValue': targetValue,
      'currentValue': currentValue,
      'isUnlocked': isUnlocked,
      'unlockedAt': unlockedAt?.toIso8601String(),
    };
  }

  factory Achievement.fromJson(Map<String, dynamic> json) {
    return Achievement(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      type: AchievementType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => AchievementType.studyDays,
      ),
      icon: json['icon'] as String,
      targetValue: json['targetValue'] as int,
      currentValue: json['currentValue'] as int? ?? 0,
      isUnlocked: json['isUnlocked'] as bool? ?? false,
      unlockedAt: json['unlockedAt'] != null
          ? DateTime.parse(json['unlockedAt'] as String)
          : null,
    );
  }

  Achievement copyWith({
    String? id,
    String? name,
    String? description,
    AchievementType? type,
    String? icon,
    int? targetValue,
    int? currentValue,
    bool? isUnlocked,
    DateTime? unlockedAt,
  }) {
    return Achievement(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      type: type ?? this.type,
      icon: icon ?? this.icon,
      targetValue: targetValue ?? this.targetValue,
      currentValue: currentValue ?? this.currentValue,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }
}
