import 'package:flutter/material.dart';
import '../models/habit.dart';

class HabitCard extends StatelessWidget {
  final Habit habit;
  final VoidCallback onCheckIn;

  const HabitCard({
    super.key,
    required this.habit,
    required this.onCheckIn,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Accent bar
          Container(
            width: 5,
            height: 74,
            decoration: BoxDecoration(
              color: habit.color,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
            ),
          ),
          // Icon
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: habit.color.withValues(alpha: 0.15),
              child: Text(
                _categoryEmoji(habit.category),
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
          // Name + category
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  habit.name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: habit.color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    habit.category,
                    style: TextStyle(
                      fontSize: 9,
                      color: habit.color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Streak
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Row(
              children: [
                const Text('🔥', style: TextStyle(fontSize: 12)),
                const SizedBox(width: 2),
                Text(
                  '${habit.streak} days',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          // Check-in button
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: onCheckIn,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: habit.isCheckedToday
                      ? habit.color
                      : habit.color.withValues(alpha: 0.15),
                ),
                child: Icon(
                  Icons.check,
                  color: habit.isCheckedToday ? Colors.white : habit.color,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _categoryEmoji(String category) {
    switch (category) {
      case 'Study': return '📚';
      case 'Health': return '💪';
      case 'Social': return '🤝';
      case 'Personal': return '⭐';
      case 'Work': return '💼';
      case 'Mindfulness': return '🧘';
      default: return '✦';
    }
  }
}
