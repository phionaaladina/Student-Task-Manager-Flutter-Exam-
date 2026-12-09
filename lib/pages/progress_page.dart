import 'package:material_ui/material_ui.dart';

import '../models/task.dart';

// TAB 2: PROGRESS
// Dashboard with a header, stat cards, progress bar, priority
// breakdown and an encouraging message. Uses the shared task list,
// so everything updates when tasks are added, completed or deleted.
class ProgressPage extends StatelessWidget {
  final List<Task> tasks;

  const ProgressPage({super.key, required this.tasks});

  // App palette
  static const Color indigo = Color(0xFF3F3D9E);
  static const Color teal = Color(0xFF14B8A6);
  static const Color amber = Color(0xFFF59E0B);
  static const Color red = Color(0xFFEF4444);
  static const Color background = Color(0xFFF5F6FA);

  // Count completed tasks using a loop and an if statement
  int countCompleted() {
    int count = 0;
    for (final task in tasks) {
      if (task.isCompleted) {
        count++;
      }
    }
    return count;
  }

  // Count pending tasks of one priority
  int pendingByPriority(String priority) {
    int count = 0;
    for (final task in tasks) {
      if (!task.isCompleted && task.priority == priority) {
        count++;
      }
    }
    return count;
  }

  String getMessage(int total, double progress) {
    if (total == 0) return 'No tasks yet. Add one to get started!';
    if (progress == 0) return "Let's get started, you can do this!";
    if (progress < 0.5) return 'Good start, keep going!';
    if (progress < 1) return 'More than halfway there. Great work!';
    return 'All tasks done. Amazing job! 🎉';
  }

  IconData getMessageIcon(int total, double progress) {
    if (total == 0) return Icons.edit_note;
    if (progress == 1) return Icons.emoji_events;
    if (progress >= 0.5) return Icons.trending_up;
    return Icons.flag;
  }

  @override
  Widget build(BuildContext context) {
    final int total = tasks.length;
    final int completed = countCompleted();
    final int pending = total - completed;
    final double progress = total == 0 ? 0.0 : completed / total;
    final int percent = (progress * 100).round();

    return Container(
      color: background,
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // ---------- Header ----------
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [indigo, Color(0xFF6C63FF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 80,
                  height: 80,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 80,
                        height: 80,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 8,
                          color: Colors.white,
                          backgroundColor: Colors.white24,
                        ),
                      ),
                      Text(
                        '$percent%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'My Progress',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '$completed of $total tasks completed',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ---------- Stat cards ----------
          Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Total',
                  value: total,
                  icon: Icons.list_alt,
                  color: indigo,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatCard(
                  label: 'Completed',
                  value: completed,
                  icon: Icons.check_circle,
                  color: teal,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatCard(
                  label: 'Pending',
                  value: pending,
                  icon: Icons.pending_actions,
                  color: amber,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // ---------- Progress bar ----------
          SectionCard(
            title: 'Overall progress',
            icon: Icons.show_chart,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 14,
                    color: teal,
                    backgroundColor: const Color(0xFFE5E7EB),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$percent% done, $pending left to go',
                  style: const TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ---------- Pending by priority ----------
          SectionCard(
            title: 'Pending by priority',
            icon: Icons.flag,
            child: Row(
              children: [
                Expanded(
                  child: PriorityBox(
                    label: 'High',
                    count: pendingByPriority('High'),
                    color: red,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PriorityBox(
                    label: 'Medium',
                    count: pendingByPriority('Medium'),
                    color: amber,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PriorityBox(
                    label: 'Low',
                    count: pendingByPriority('Low'),
                    color: teal,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ---------- Encouraging message ----------
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFEEF2FF),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: indigo.withValues(alpha: 0.2)),
            ),
            child: Row(
              children: [
                Icon(getMessageIcon(total, progress), color: indigo, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    getMessage(total, progress),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: indigo,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// One number with an icon and a label
class StatCard extends StatelessWidget {
  final String label;
  final int value;
  final IconData icon;
  final Color color;

  const StatCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: color.withValues(alpha: 0.12),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 8),
            Text(
              '$value',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

// A white card with a small title row
class SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const SectionCard({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: const Color(0xFF3F3D9E)),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }
}

// A small coloured box showing a priority and its count
class PriorityBox extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const PriorityBox({
    super.key,
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            '$count',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(label, style: TextStyle(fontSize: 12, color: color)),
        ],
      ),
    );
  }
}