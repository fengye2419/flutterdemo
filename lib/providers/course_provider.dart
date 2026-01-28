import 'package:flutter/foundation.dart';
import '../models/course.dart';
import '../models/lesson.dart';
import '../models/question.dart';
import '../services/course_service.dart';

class CourseProvider with ChangeNotifier {
  final CourseService _courseService = CourseService();
  
  List<Course> _courses = [];
  Course? _selectedCourse;
  List<Lesson> _lessons = [];
  Lesson? _selectedLesson;
  List<Question> _questions = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Course> get courses => _courses;
  Course? get selectedCourse => _selectedCourse;
  List<Lesson> get lessons => _lessons;
  Lesson? get selectedLesson => _selectedLesson;
  List<Question> get questions => _questions;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadCourses() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _courses = await _courseService.getAllCourses();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = '加载课程失败: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadCoursesByCategory(CourseCategory category) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _courses = await _courseService.getCoursesByCategory(category);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = '加载课程失败: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchCourses(String query) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _courses = await _courseService.searchCourses(query);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = '搜索课程失败: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> selectCourse(String courseId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _selectedCourse = await _courseService.getCourseById(courseId);
      if (_selectedCourse != null) {
        _lessons = await _courseService.getLessonsByCourseId(courseId);
      }
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = '加载课程详情失败: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> selectLesson(String lessonId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // 首先尝试从已加载的lessons列表中查找
      Lesson? lesson;
      try {
        lesson = _lessons.firstWhere((l) => l.id == lessonId);
      } catch (e) {
        // 如果不在已加载列表中，从服务获取
        lesson = await _courseService.getLessonById(lessonId);
        // 如果找到了章节但还没有加载对应的课程章节列表，需要加载
        if (lesson != null && _selectedCourse?.id != lesson.courseId) {
          _lessons = await _courseService.getLessonsByCourseId(lesson.courseId);
        }
      }

      _selectedLesson = lesson;
      if (_selectedLesson != null) {
        _questions = await _courseService.getQuestionsByLessonId(lessonId);
      }
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = '加载章节详情失败: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearSelection() {
    _selectedCourse = null;
    _selectedLesson = null;
    _lessons = [];
    _questions = [];
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
