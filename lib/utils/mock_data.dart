import '../models/course.dart';
import '../models/lesson.dart';
import '../models/question.dart';
import '../models/achievement.dart';

class MockData {
  // 生成模拟课程数据
  static List<Course> generateCourses() {
    return [
      Course(
        id: 'course_001',
        title: '小学数学基础',
        description: '适合小学低年级学生的数学入门课程，包含加减法、乘除法等基础运算。',
        category: CourseCategory.math,
        totalLessons: 10,
        totalDuration: 300,
        rating: 4.8,
        studentCount: 1250,
        tags: ['基础', '入门', '数学'],
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
      ),
      Course(
        id: 'course_002',
        title: '语文阅读理解',
        description: '提升阅读理解能力，学习文章分析技巧，培养良好的阅读习惯。',
        category: CourseCategory.chinese,
        totalLessons: 12,
        totalDuration: 360,
        rating: 4.6,
        studentCount: 980,
        tags: ['阅读', '理解', '语文'],
        createdAt: DateTime.now().subtract(const Duration(days: 25)),
      ),
      Course(
        id: 'course_003',
        title: '英语单词记忆',
        description: '通过科学的方法记忆英语单词，提高词汇量，增强英语表达能力。',
        category: CourseCategory.english,
        totalLessons: 15,
        totalDuration: 450,
        rating: 4.9,
        studentCount: 2100,
        tags: ['单词', '记忆', '英语'],
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
      ),
      Course(
        id: 'course_004',
        title: '自然科学探索',
        description: '探索自然界的奥秘，了解动植物、天气、地理等科学知识。',
        category: CourseCategory.science,
        totalLessons: 8,
        totalDuration: 240,
        rating: 4.7,
        studentCount: 750,
        tags: ['科学', '自然', '探索'],
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
      ),
      Course(
        id: 'course_005',
        title: '中国历史故事',
        description: '了解中国历史，学习历史故事，培养历史文化素养。',
        category: CourseCategory.history,
        totalLessons: 20,
        totalDuration: 600,
        rating: 4.5,
        studentCount: 650,
        tags: ['历史', '故事', '文化'],
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
    ];
  }

  // 生成模拟课程章节
  static List<Lesson> generateLessons(String courseId) {
    final lessons = <Lesson>[];
    final lessonTitles = [
      '第一章：基础知识',
      '第二章：进阶学习',
      '第三章：综合应用',
      '第四章：实践练习',
      '第五章：总结复习',
    ];

    for (int i = 0; i < 5; i++) {
      lessons.add(Lesson(
        id: 'lesson_${courseId}_${i + 1}',
        courseId: courseId,
        title: lessonTitles[i],
        description: '这是${lessonTitles[i]}的详细内容，包含丰富的知识点和练习题。',
        order: i + 1,
        duration: 30 + i * 10,
        content: '这是第${i + 1}章的学习内容。\n\n包含多个知识点：\n1. 知识点A\n2. 知识点B\n3. 知识点C\n\n请认真学习并完成相关练习。',
        knowledgePoints: ['知识点${i + 1}_1', '知识点${i + 1}_2', '知识点${i + 1}_3'],
        questionIds: [
          'question_${courseId}_${i + 1}_1',
          'question_${courseId}_${i + 1}_2',
          'question_${courseId}_${i + 1}_3',
        ],
      ));
    }

    return lessons;
  }

  // 生成模拟题目
  static List<Question> generateQuestions(String lessonId) {
    return [
      Question(
        id: 'question_${lessonId}_1',
        lessonId: lessonId,
        type: QuestionType.singleChoice,
        difficulty: Difficulty.easy,
        content: '下列哪个选项是正确的？',
        options: ['选项A', '选项B', '选项C', '选项D'],
        correctAnswers: ['选项A'],
        explanation: '选项A是正确的，因为...',
        knowledgePoints: ['基础概念'],
        points: 10,
      ),
      Question(
        id: 'question_${lessonId}_2',
        lessonId: lessonId,
        type: QuestionType.multipleChoice,
        difficulty: Difficulty.medium,
        content: '以下哪些选项是正确的？（多选）',
        options: ['选项A', '选项B', '选项C', '选项D'],
        correctAnswers: ['选项A', '选项C'],
        explanation: '选项A和C都是正确的，因为...',
        knowledgePoints: ['综合应用'],
        points: 15,
      ),
      Question(
        id: 'question_${lessonId}_3',
        lessonId: lessonId,
        type: QuestionType.trueFalse,
        difficulty: Difficulty.easy,
        content: '这个说法是正确的。',
        options: ['正确', '错误'],
        correctAnswers: ['正确'],
        explanation: '这个说法是正确的，因为...',
        knowledgePoints: ['基础判断'],
        points: 5,
      ),
      Question(
        id: 'question_${lessonId}_4',
        lessonId: lessonId,
        type: QuestionType.fillBlank,
        difficulty: Difficulty.hard,
        content: '请填写空白处：1 + 1 = ___',
        options: [],
        correctAnswers: ['2'],
        explanation: '1 + 1 = 2，这是基本的加法运算。',
        knowledgePoints: ['计算能力'],
        points: 10,
      ),
    ];
  }

  // 生成模拟成就数据
  static List<Achievement> generateAchievements() {
    return [
      Achievement(
        id: 'ach_001',
        name: '初出茅庐',
        description: '完成第一天的学习',
        type: AchievementType.studyDays,
        icon: 'star',
        targetValue: 1,
      ),
      Achievement(
        id: 'ach_002',
        name: '坚持不懈',
        description: '连续学习7天',
        type: AchievementType.continuousLearning,
        icon: 'fire',
        targetValue: 7,
      ),
      Achievement(
        id: 'ach_003',
        name: '学习达人',
        description: '累计学习30天',
        type: AchievementType.studyDays,
        icon: 'trophy',
        targetValue: 30,
      ),
      Achievement(
        id: 'ach_004',
        name: '完美答题',
        description: '单次练习获得满分',
        type: AchievementType.perfectScore,
        icon: 'medal',
        targetValue: 1,
      ),
      Achievement(
        id: 'ach_005',
        name: '课程完成者',
        description: '完成第一个课程',
        type: AchievementType.courseCompletion,
        icon: 'certificate',
        targetValue: 1,
      ),
      Achievement(
        id: 'ach_006',
        name: '练习达人',
        description: '完成100道练习题',
        type: AchievementType.practiceMaster,
        icon: 'target',
        targetValue: 100,
      ),
    ];
  }
}
