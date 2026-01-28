class Lesson {
  final String id;
  final String courseId;
  final String title;
  final String description;
  final int order;
  final int duration; // 时长（分钟）
  final String? videoUrl;
  final String content; // 文本内容
  final List<String> knowledgePoints; // 知识点列表
  final List<String> questionIds; // 关联的题目ID列表

  Lesson({
    required this.id,
    required this.courseId,
    required this.title,
    required this.description,
    required this.order,
    required this.duration,
    this.videoUrl,
    required this.content,
    this.knowledgePoints = const [],
    this.questionIds = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'courseId': courseId,
      'title': title,
      'description': description,
      'order': order,
      'duration': duration,
      'videoUrl': videoUrl,
      'content': content,
      'knowledgePoints': knowledgePoints,
      'questionIds': questionIds,
    };
  }

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'] as String,
      courseId: json['courseId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      order: json['order'] as int,
      duration: json['duration'] as int,
      videoUrl: json['videoUrl'] as String?,
      content: json['content'] as String,
      knowledgePoints: (json['knowledgePoints'] as List<dynamic>?)
              ?.cast<String>() ??
          [],
      questionIds:
          (json['questionIds'] as List<dynamic>?)?.cast<String>() ?? [],
    );
  }
}
