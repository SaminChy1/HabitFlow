import 'package:flutter/material.dart';
class Habit {
  final String id;
  final String name;
  final String category;
  final Color color;
  final String frequency;
  final String? note;
  bool isCheckedToday;
  int streak;

  Habit({
    required this.id,
    required this.name,
    required this.category,
    required this.color,
    required this.frequency,
    this.note,
    this.isCheckedToday = false,
    this.streak = 0,
  });
}
