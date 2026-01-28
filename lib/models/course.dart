enum CourseCategory {
  math,
  chinese,
  english,
  science,
  history,
  geography,
}

class Course {
  final String id;
  final String title;
  final String description;
  final CourseCategory category;
  final String? coverImage;
  final int totalLessons;
  final int totalDuration; // 总时长（分钟）
  final double rating;
  final int studentCount;
  final List<String> tags;
  final DateTime createdAt;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.coverImage,
    required this.totalLessons,
    required this.totalDuration,
    this.rating = 0.0,
    this.studentCount = 0,
    this.tags = const [],
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category.name,
      'coverImage': coverImage,
      'totalLessons': totalLessons,
      'totalDuration': totalDuration,
      'rating': rating,
      'studentCount': studentCount,
      'tags': tags,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: CourseCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => CourseCategory.math,
      ),
      coverImage: json['coverImage'] as String?,
      totalLessons: json['totalLessons'] as int,
      totalDuration: json['totalDuration'] as int,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      studentCount: json['studentCount'] as int? ?? 0,
      tags: (json['tags'] as List<dynamic>?)?.cast<String>() ?? [],
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
