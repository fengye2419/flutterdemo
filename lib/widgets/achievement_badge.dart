import 'package:flutter/material.dart';
import '../models/achievement.dart';

class AchievementBadge extends StatelessWidget {
  final Achievement achievement;
  final double size;

  const AchievementBadge({
    super.key,
    required this.achievement,
    this.size = 80,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: achievement.name,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: achievement.isUnlocked
              ? Theme.of(context).colorScheme.primaryContainer
              : Colors.grey[300],
          border: Border.all(
            color: achievement.isUnlocked
                ? Theme.of(context).colorScheme.primary
                : Colors.grey,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getIcon(achievement.icon),
              size: size * 0.4,
              color: achievement.isUnlocked
                  ? Theme.of(context).colorScheme.primary
                  : Colors.grey,
            ),
            if (achievement.isUnlocked)
              const Icon(
                Icons.check_circle,
                size: 16,
                color: Colors.green,
              ),
          ],
        ),
      ),
    );
  }

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'star':
        return Icons.star;
      case 'fire':
        return Icons.local_fire_department;
      case 'trophy':
        return Icons.emoji_events;
      case 'medal':
        return Icons.military_tech;
      case 'certificate':
        return Icons.workspace_premium;
      case 'target':
        return Icons.gps_fixed;
      default:
        return Icons.star;
    }
  }
}
