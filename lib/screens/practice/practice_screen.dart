import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../providers/course_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/question.dart';
import '../../widgets/question_widget.dart';
import 'result_screen.dart';

class PracticeScreen extends StatefulWidget {
  final String lessonId;

  const PracticeScreen({
    super.key,
    required this.lessonId,
  });

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  Map<String, List<String>> _answers = {};
  DateTime? _startTime;

  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CourseProvider>().selectLesson(widget.lessonId);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _handleAnswerSelected(String questionId, List<String> answers) {
    setState(() {
      _answers[questionId] = answers;
    });
  }

  void _handleSubmit() {
    final courseProvider = context.read<CourseProvider>();
    final questions = courseProvider.questions;

    if (questions.isEmpty) return;

    // 计算得分
    int totalScore = 0;
    int correctCount = 0;
    final results = <String, bool>{};

    for (final question in questions) {
      final userAnswers = _answers[question.id] ?? [];
      final isCorrect = question.isCorrect(userAnswers);
      results[question.id] = isCorrect;

      if (isCorrect) {
        totalScore += question.points;
        correctCount++;
      }
    }

    final endTime = DateTime.now();
    final timeSpent = _startTime != null
        ? endTime.difference(_startTime!).inSeconds
        : 0;

    if (mounted) {
      context.push(
        '/practice/result',
        extra: {
          'totalScore': totalScore,
          'totalQuestions': questions.length,
          'correctCount': correctCount,
          'timeSpent': timeSpent,
          'results': results,
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('练习'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Consumer<CourseProvider>(
              builder: (context, courseProvider, child) {
                final total = courseProvider.questions.length;
                return Center(
                  child: Text(
                    '${_currentIndex + 1}/$total',
                    style: const TextStyle(fontSize: 16),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: Consumer<CourseProvider>(
        builder: (context, courseProvider, child) {
          if (courseProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final questions = courseProvider.questions;
          if (questions.isEmpty) {
            return const Center(
              child: Text('暂无题目'),
            );
          }

          return Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: questions.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final question = questions[index];
                    return QuestionWidget(
                      question: question,
                      onAnswerSelected: (answers) {
                        _handleAnswerSelected(question.id, answers);
                      },
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    if (_currentIndex > 0)
                      OutlinedButton(
                        onPressed: () {
                          _pageController.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: const Text('上一题'),
                      ),
                    const Spacer(),
                    if (_currentIndex < questions.length - 1)
                      ElevatedButton(
                        onPressed: () {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: const Text('下一题'),
                      )
                    else
                      ElevatedButton(
                        onPressed: _handleSubmit,
                        child: const Text('提交答案'),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
