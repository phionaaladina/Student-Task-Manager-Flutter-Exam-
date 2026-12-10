import 'package:material_ui/material_ui.dart';

class TimetablePage extends StatelessWidget {
  const TimetablePage({super.key});

  static const Color _indigo = Color(0xFF3F3D9E);
  static const Color _violet = Color(0xFF6C63FF);
  static const Color _background = Color(0xFFF5F6FA);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> schedule = [
      {
        'day': 'Monday',
        'time': '09:00 AM - 11:00 AM',
        'course': 'Dart & Flutter Development',
      },
      {
        'day': 'Tuesday',
        'time': '11:00 AM - 01:00 PM',
        'course': 'Object-Oriented Programming',
      },
      {
        'day': 'Wednesday',
        'time': '02:00 PM - 04:00 PM',
        'course': 'Database Systems',
      },
      {
        'day': 'Thursday',
        'time': '10:00 AM - 12:00 PM',
        'course': 'Software Engineering',
      },
    ];

    return Container(
      color: _background,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Weekly Timetable',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: _indigo,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: schedule.length,
                itemBuilder: (context, index) {
                  final item = schedule[index];
                  return Card(
                    color: const Color(0xFFEEF2FF),
                    margin: const EdgeInsets.only(bottom: 10),
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(color: Color(0xFFD8D5FF)),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: _indigo.withValues(alpha: 0.12),
                        child: const Icon(Icons.schedule, color: _indigo),
                      ),
                      title: Text(
                        item['course']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: _indigo,
                        ),
                      ),
                      subtitle: Text(
                        '${item['day']} • ${item['time']}',
                        style: const TextStyle(color: _violet),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
