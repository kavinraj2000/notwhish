import 'package:flutter/material.dart';



class RoutineItem {
  final String title;
  final String streak;
  final String duration;
  final Color iconBg;
  final IconData icon;
  final bool completed;

  const RoutineItem({
    required this.title,
    required this.streak,
    required this.duration,
    required this.iconBg,
    required this.icon,
    this.completed = false,
  });
}

// ─── Home Screen ────────────────────────────────────────────────
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedDay = 10;

  final List<Map<String, dynamic>> weekDays = [
    {'label': 'Mon', 'date': 7},
    {'label': 'Tue', 'date': 8},
    {'label': 'Wed', 'date': 9},
    {'label': 'Thu', 'date': 10},
    {'label': 'Fri', 'date': 11},
    {'label': 'Sat', 'date': 12},
    {'label': 'Sun', 'date': 13},
  ];

  final List<RoutineItem> routines = const [
    RoutineItem(
      title: 'Drink a glass of water',
      streak: 'Streak 3 days',
      duration: '5 min',
      iconBg: Color(0xFFFFE5CC),
      icon: Icons.local_drink_outlined,
      completed: true,
    ),
    RoutineItem(
      title: 'Meditate to relax',
      streak: 'Streak 2 days',
      duration: '15 min',
      iconBg: Color(0xFFD6EED6),
      icon: Icons.self_improvement,
      completed: true,
    ),
    RoutineItem(
      title: 'Stretch for 10 minutes',
      streak: 'Streak 5 days',
      duration: '10 min',
      iconBg: Color(0xFFE8D6F5),
      icon: Icons.accessibility_new,
      completed: false,
    ),
    RoutineItem(
      title: 'Go for a short walk',
      streak: 'Streak 3 days',
      duration: '20 min',
      iconBg: Color(0xFFFFE5CC),
      icon: Icons.directions_walk,
      completed: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EA),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  _buildHeader(),
                  const SizedBox(height: 24),
                  _buildWeekCalendar(),
                  const SizedBox(height: 20),
                  _buildReminderCard(),
                  const SizedBox(height: 28),
                  _buildRoutineSection(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
            // FAB
            Positioned(
              bottom: 24,
              right: 20,
              child: _buildFAB(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Morning, Budi',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2C2416),
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Thursday, 10 March, 2025',
              style: TextStyle(
                fontSize: 13,
                color: const Color(0xFF2C2416).withOpacity(0.5),
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        // Avatar
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFE8C9A0),
            border: Border.all(color: const Color(0xFFD4A870), width: 2),
          ),
          child: const Center(
            child: Text('🐻', style: TextStyle(fontSize: 22)),
          ),
        ),
      ],
    );
  }

  Widget _buildWeekCalendar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: weekDays.map((day) {
        final isSelected = day['date'] == selectedDay;
        return GestureDetector(
          onTap: () => setState(() => selectedDay = day['date']),
          child: Column(
            children: [
              Text(
                day['label'],
                style: TextStyle(
                  fontSize: 12,
                  color: isSelected
                      ? const Color(0xFF2C2416)
                      : const Color(0xFF2C2416).withOpacity(0.4),
                  fontWeight:
                      isSelected ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
              const SizedBox(height: 8),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? const Color(0xFF2C2416)
                      : Colors.transparent,
                ),
                child: Center(
                  child: Text(
                    '${day['date']}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? Colors.white
                          : const Color(0xFF2C2416).withOpacity(0.7),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ── Reminder Card ───────────────────────────────────────────
  Widget _buildReminderCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF5C897),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Set the reminder',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2C2416),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Never miss your morning routine!\nSet a reminder to stay on track',
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color(0xFF2C2416).withOpacity(0.65),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C2416),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Text(
                      'Set Now',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Bell emoji decoration
          Column(
            children: [
              const Text('🔔', style: TextStyle(fontSize: 52)),
              const SizedBox(height: 4),
              // Decorative dots
              Row(
                children: List.generate(
                  3,
                  (i) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFE8A060).withOpacity(0.6),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Daily Routine Section ───────────────────────────────────
  Widget _buildRoutineSection() {
    return Column(
      children: [
        // Section Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Daily routine',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2C2416),
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: Text(
                'See all',
                style: TextStyle(
                  fontSize: 14,
                  color: const Color(0xFF2C2416).withOpacity(0.5),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Routine Items
        ...routines.map((item) => _buildRoutineItem(item)).toList(),
      ],
    );
  }

  Widget _buildRoutineItem(RoutineItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          // Completion circle
          Container(
            width: 22,
            height: 22,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: item.completed
                  ? const Color(0xFFF5C897)
                  : Colors.transparent,
              border: Border.all(
                color: item.completed
                    ? const Color(0xFFF5C897)
                    : const Color(0xFF2C2416).withOpacity(0.2),
                width: 2,
              ),
            ),
            child: item.completed
                ? const Icon(Icons.check, size: 13, color: Color(0xFF2C2416))
                : null,
          ),
          // Card
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.75),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2C2416).withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Icon box
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: item.iconBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(item.icon,
                        color: const Color(0xFF2C2416), size: 20),
                  ),
                  const SizedBox(width: 12),
                  // Text
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2C2416),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item.streak,
                          style: TextStyle(
                            fontSize: 11.5,
                            color:
                                const Color(0xFF2C2416).withOpacity(0.45),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Duration
                  Row(
                    children: [
                      Icon(Icons.access_time_rounded,
                          size: 13,
                          color: const Color(0xFF2C2416).withOpacity(0.4)),
                      const SizedBox(width: 3),
                      Text(
                        item.duration,
                        style: TextStyle(
                          fontSize: 12,
                          color: const Color(0xFF2C2416).withOpacity(0.5),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── FAB ─────────────────────────────────────────────────────
  Widget _buildFAB() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: const Color(0xFF2C2416),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2C2416).withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Icon(Icons.add, color: Colors.white, size: 26),
      ),
    );
  }
}