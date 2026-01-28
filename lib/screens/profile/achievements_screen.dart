import 'package:flutter/material.dart';
import '../../models/achievement.dart';
import '../../utils/mock_data.dart';
import '../../widgets/achievement_badge.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final achievements = MockData.generateAchievements();

    return Scaffold(
      appBar: AppBar(
        title: const Text('我的成就'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: achievements.length,
        itemBuilder: (context, index) {
          final achievement = achievements[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: AchievementBadge(
                achievement: achievement,
                size: 60,
              ),
              title: Text(achievement.name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(achievement.description),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: achievement.currentValue / achievement.targetValue,
                    backgroundColor: Colors.grey[300],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${achievement.currentValue} / ${achievement.targetValue}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              trailing: achievement.isUnlocked
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : const Icon(Icons.lock, color: Colors.grey),
            ),
          );
        },
      ),
    );
  }
}
