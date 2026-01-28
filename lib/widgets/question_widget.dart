import 'package:flutter/material.dart';
import '../models/question.dart';

class QuestionWidget extends StatefulWidget {
  final Question question;
  final Function(List<String>)? onAnswerSelected;

  const QuestionWidget({
    super.key,
    required this.question,
    this.onAnswerSelected,
  });

  @override
  State<QuestionWidget> createState() => _QuestionWidgetState();
}

class _QuestionWidgetState extends State<QuestionWidget> {
  List<String> _selectedAnswers = [];
  bool _showExplanation = false;

  @override
  void initState() {
    super.initState();
    if (widget.question.type == QuestionType.fillBlank) {
      _selectedAnswers = [''];
    }
  }

  void _handleAnswerChange(String answer, bool isSelected) {
    setState(() {
      if (widget.question.type == QuestionType.multipleChoice) {
        if (isSelected) {
          if (!_selectedAnswers.contains(answer)) {
            _selectedAnswers.add(answer);
          }
        } else {
          _selectedAnswers.remove(answer);
        }
      } else {
        _selectedAnswers = [answer];
      }
      widget.onAnswerSelected?.call(_selectedAnswers);
    });
  }

  void _handleFillBlankChange(String value) {
    setState(() {
      _selectedAnswers = [value];
      widget.onAnswerSelected?.call(_selectedAnswers);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _getDifficultyColor(widget.question.difficulty),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    _getDifficultyText(widget.question.difficulty),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${widget.question.points}分',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              widget.question.content,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            if (widget.question.type == QuestionType.fillBlank)
              TextField(
                decoration: const InputDecoration(
                  hintText: '请输入答案',
                  border: OutlineInputBorder(),
                ),
                onChanged: _handleFillBlankChange,
              )
            else if (widget.question.type == QuestionType.trueFalse)
              ...widget.question.options.map((option) {
                final isSelected = _selectedAnswers.contains(option);
                return RadioListTile<String>(
                  title: Text(option),
                  value: option,
                  groupValue: isSelected ? option : null,
                  onChanged: (value) {
                    if (value != null) {
                      _handleAnswerChange(value, true);
                    }
                  },
                );
              })
            else
              ...widget.question.options.asMap().entries.map((entry) {
                final index = entry.key;
                final option = entry.value;
                final isSelected = _selectedAnswers.contains(option);
                final optionLabel = String.fromCharCode(65 + index); // A, B, C, D

                return CheckboxListTile(
                  title: Text('$optionLabel. $option'),
                  value: isSelected,
                  onChanged: (value) {
                    _handleAnswerChange(option, value ?? false);
                  },
                );
              }),
            if (_showExplanation) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '解析',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(widget.question.explanation),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () {
                setState(() {
                  _showExplanation = !_showExplanation;
                });
              },
              child: Text(_showExplanation ? '隐藏解析' : '查看解析'),
            ),
          ],
        ),
      ),
    );
  }

  Color _getDifficultyColor(Difficulty difficulty) {
    switch (difficulty) {
      case Difficulty.easy:
        return Colors.green;
      case Difficulty.medium:
        return Colors.orange;
      case Difficulty.hard:
        return Colors.red;
    }
  }

  String _getDifficultyText(Difficulty difficulty) {
    switch (difficulty) {
      case Difficulty.easy:
        return '简单';
      case Difficulty.medium:
        return '中等';
      case Difficulty.hard:
        return '困难';
    }
  }
}
