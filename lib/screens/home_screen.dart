import 'package:flutter/material.dart';
import '../models/habit.dart';
import '../widgets/habit_card.dart';
import 'add_habit_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Habit> _habits = [
    Habit(
      id: '1',
      name: 'Morning Study',
      category: 'Study',
      color: const Color(0xFF6C63FF),
      frequency: 'Daily',
      streak: 7,
      isCheckedToday: false,
    ),
    Habit(
      id: '2',
      name: 'Drink Water',
      category: 'Health',
      color: const Color(0xFF18B745),
      frequency: 'Daily',
      streak: 12,
      isCheckedToday: true,
    ),
    Habit(
      id: '3',
      name: 'Evening Walk',
      category: 'Health',
      color: const Color(0xFFF09212),
      frequency: 'Daily',
      streak: 3,
      isCheckedToday: false,
    ),
  ];

  int get _completedCount =>
      _habits.where((h) => h.isCheckedToday).length;

  double get _progressPercent =>
      _habits.isEmpty ? 0 : _completedCount / _habits.length;

  void _toggleCheckIn(String id) {
    setState(() {
      final habit = _habits.firstWhere((h) => h.id == id);
      habit.isCheckedToday = !habit.isCheckedToday;
      if (habit.isCheckedToday) {
        habit.streak++;
      } else {
        if (habit.streak > 0) habit.streak--;
      }
    });
  }

  void _addHabit(Habit habit) {
    setState(() {
      _habits.add(habit);
    });
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    const days = ['Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday'];
    final dayName = days[now.weekday - 1];
    final months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    final dateStr = '$dayName, ${now.day} ${months[now.month - 1]} ${now.year}';

    return Scaffold(
      backgroundColor: const Color(0xFFF5F4FF),
      body: SafeArea(
        child: Column(
          children: [
            // ── HEADER ──────────────────────────────────────
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              color: const Color(0xFFEDECFF),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good Morning! 👋',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                      const Text(
                        'Samin',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        dateStr,
                        style: TextStyle(fontSize: 10, color: Colors.grey[500]),
                      ),
                      const SizedBox(width: 8),
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: const Color(0xFF9C95FF),
                        child: const Text(
                          'SC',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── PROGRESS CARD ────────────────────────
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEDECFF),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Today's Progress",
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.purple[400],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$_completedCount of ${_habits.length} habits completed',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A1A2E),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: LinearProgressIndicator(
                                    value: _progressPercent,
                                    minHeight: 8,
                                    backgroundColor: const Color(0xFFD8D5FF),
                                    valueColor:
                                        const AlwaysStoppedAnimation<Color>(
                                            Color(0xFF6C63FF)),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${(_progressPercent * 100).round()}%',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF6C63FF),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // ── STAT CARDS ───────────────────────────
                    Row(
                      children: [
                        Expanded(
                          child: _statCard(
                            '🔥',
                            '${_habits.map((h) => h.streak).reduce((a, b) => a > b ? a : b)} days',
                            'Best Streak',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _statCard(
                            '🏆',
                            '${_habits.where((h) => h.streak >= 7).length} badges',
                            'Earned',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // ── MY HABITS ────────────────────────────
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'My Habits',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A1A2E),
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const AddHabitScreen(),
                              ),
                            );
                            if (result != null && result is Habit) {
                              _addHabit(result);
                            }
                          },
                          icon: const Icon(Icons.add, size: 14),
                          label: const Text('Add', style: TextStyle(fontSize: 12)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6C63FF),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // ── HABIT LIST ───────────────────────────
                    ..._habits.map(
                      (habit) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: HabitCard(
                          habit: habit,
                          onCheckIn: () => _toggleCheckIn(habit.id),
                        ),
                      ),
                    ),

                    if (_habits.isEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32),
                          child: Text(
                            'No habits yet.\nTap + Add to get started!',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey[400]),
                          ),
                        ),
                      ),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // ── FAB ─────────────────────────────────────────────
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddHabitScreen()),
          );
          if (result != null && result is Habit) {
            _addHabit(result);
          }
        },
        backgroundColor: const Color(0xFF6C63FF),
        child: const Icon(Icons.add, color: Colors.white),
      ),

      // ── BOTTOM NAV ──────────────────────────────────────
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFEDECFF),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: Color(0xFF6C63FF)),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_outlined),
            selectedIcon: Icon(Icons.list, color: Color(0xFF6C63FF)),
            label: 'Habits',
          ),
          NavigationDestination(
            icon: Icon(Icons.emoji_events_outlined),
            selectedIcon:
                Icon(Icons.emoji_events, color: Color(0xFF6C63FF)),
            label: 'Badges',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings, color: Color(0xFF6C63FF)),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _statCard(String icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFEDECFF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              Text(
                label,
                style: TextStyle(fontSize: 9, color: Colors.grey[500]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
