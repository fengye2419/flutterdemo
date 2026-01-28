enum QuestionType {
  singleChoice, // 单选题
  multipleChoice, // 多选题
  fillBlank, // 填空题
  trueFalse, // 判断题
}

enum Difficulty {
  easy,
  medium,
  hard,
}

class Question {
  final String id;
  final String lessonId;
  final QuestionType type;
  final Difficulty difficulty;
  final String content;
  final List<String> options; // 选项（选择题用）
  final List<String> correctAnswers; // 正确答案
  final String explanation; // 解析
  final List<String> knowledgePoints; // 关联的知识点
  final int points; // 分值

  Question({
    required this.id,
    required this.lessonId,
    required this.type,
    required this.difficulty,
    required this.content,
    this.options = const [],
    required this.correctAnswers,
    required this.explanation,
    this.knowledgePoints = const [],
    this.points = 10,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'lessonId': lessonId,
      'type': type.name,
      'difficulty': difficulty.name,
      'content': content,
      'options': options,
      'correctAnswers': correctAnswers,
      'explanation': explanation,
      'knowledgePoints': knowledgePoints,
      'points': points,
    };
  }

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'] as String,
      lessonId: json['lessonId'] as String,
      type: QuestionType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => QuestionType.singleChoice,
      ),
      difficulty: Difficulty.values.firstWhere(
        (e) => e.name == json['difficulty'],
        orElse: () => Difficulty.medium,
      ),
      content: json['content'] as String,
      options: (json['options'] as List<dynamic>?)?.cast<String>() ?? [],
      correctAnswers:
          (json['correctAnswers'] as List<dynamic>?)?.cast<String>() ?? [],
      explanation: json['explanation'] as String,
      knowledgePoints:
          (json['knowledgePoints'] as List<dynamic>?)?.cast<String>() ?? [],
      points: json['points'] as int? ?? 10,
    );
  }

  bool isCorrect(List<String> userAnswers) {
    if (userAnswers.length != correctAnswers.length) {
      return false;
    }
    final sortedUser = List<String>.from(userAnswers)..sort();
    final sortedCorrect = List<String>.from(correctAnswers)..sort();
    return sortedUser.toString() == sortedCorrect.toString();
  }
}
