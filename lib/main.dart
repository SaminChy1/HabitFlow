import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(const HabitFlowApp());

class HabitFlowApp extends StatelessWidget {
  const HabitFlowApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HabitFlow',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C63FF)),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
