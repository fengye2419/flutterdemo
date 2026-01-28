import '../models/course.dart';
import '../models/lesson.dart';
import '../models/question.dart';
import '../utils/mock_data.dart';

class CourseService {
  // 获取所有课程
  Future<List<Course>> getAllCourses() async {
    // 模拟网络延迟
    await Future.delayed(const Duration(milliseconds: 300));
    return MockData.generateCourses();
  }

  // 根据分类获取课程
  Future<List<Course>> getCoursesByCategory(CourseCategory category) async {
    final allCourses = await getAllCourses();
    return allCourses.where((course) => course.category == category).toList();
  }

  // 根据ID获取课程
  Future<Course?> getCourseById(String courseId) async {
    final courses = await getAllCourses();
    try {
      return courses.firstWhere((course) => course.id == courseId);
    } catch (e) {
      return null;
    }
  }

  // 搜索课程
  Future<List<Course>> searchCourses(String query) async {
    final courses = await getAllCourses();
    final lowerQuery = query.toLowerCase();
    return courses.where((course) {
      return course.title.toLowerCase().contains(lowerQuery) ||
          course.description.toLowerCase().contains(lowerQuery) ||
          course.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
    }).toList();
  }

  // 获取课程的所有章节
  Future<List<Lesson>> getLessonsByCourseId(String courseId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return MockData.generateLessons(courseId);
  }

  // 根据ID获取章节
  Future<Lesson?> getLessonById(String lessonId) async {
    // 从lessonId中提取courseId（格式：lesson_courseId_order）
    // 例如：lesson_course_001_1 -> course_001
    if (!lessonId.startsWith('lesson_')) return null;
    
    // 去掉 'lesson_' 前缀
    final withoutPrefix = lessonId.substring(7); // 'lesson_'.length = 7
    
    // 找到最后一个 '_' 的位置（这是 order 和 courseId 的分隔符）
    final lastUnderscoreIndex = withoutPrefix.lastIndexOf('_');
    if (lastUnderscoreIndex == -1) return null;
    
    // 提取 courseId（去掉最后的 _order 部分）
    final courseId = withoutPrefix.substring(0, lastUnderscoreIndex);

    final lessons = await getLessonsByCourseId(courseId);
    try {
      return lessons.firstWhere((lesson) => lesson.id == lessonId);
    } catch (e) {
      return null;
    }
  }

  // 获取章节的所有题目
  Future<List<Question>> getQuestionsByLessonId(String lessonId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return MockData.generateQuestions(lessonId);
  }

  // 根据ID获取题目
  Future<Question?> getQuestionById(String questionId) async {
    // 从questionId中提取lessonId（格式：question_lessonId_order）
    final parts = questionId.split('_');
    if (parts.length < 3) return null;

    final lessonId = '${parts[0]}_${parts[1]}_${parts[2]}';
    final questions = await getQuestionsByLessonId(lessonId);
    try {
      return questions.firstWhere((question) => question.id == questionId);
    } catch (e) {
      return null;
    }
  }
}
