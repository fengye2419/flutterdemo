import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ResultScreen extends StatelessWidget {
  final int totalScore;
  final int totalQuestions;
  final int correctCount;
  final int timeSpent;
  final Map<String, bool> results;

  const ResultScreen({
    super.key,
    required this.totalScore,
    required this.totalQuestions,
    required this.correctCount,
    required this.timeSpent,
    required this.results,
  });

  @override
  Widget build(BuildContext context) {
    final accuracy = totalQuestions > 0
        ? (correctCount / totalQuestions * 100).toStringAsFixed(1)
        : '0.0';
    final minutes = timeSpent ~/ 60;
    final seconds = timeSpent % 60;

    return Scaffold(
      appBar: AppBar(
        title: const Text('练习结果'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                double.parse(accuracy) >= 80
                    ? Icons.check_circle
                    : double.parse(accuracy) >= 60
                        ? Icons.info
                        : Icons.error,
                size: 80,
                color: double.parse(accuracy) >= 80
                    ? Colors.green
                    : double.parse(accuracy) >= 60
                        ? Colors.orange
                        : Colors.red,
              ),
              const SizedBox(height: 24),
              Text(
                '总分: $totalScore 分',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      _buildStatRow(
                        context,
                        '正确题数',
                        '$correctCount / $totalQuestions',
                      ),
                      const Divider(),
                      _buildStatRow(
                        context,
                        '正确率',
                        '$accuracy%',
                      ),
                      const Divider(),
                      _buildStatRow(
                        context,
                        '用时',
                        '${minutes}分${seconds}秒',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () {
                  context.pop();
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text('返回'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }
}
