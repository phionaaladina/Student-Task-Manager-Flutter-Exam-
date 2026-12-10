import 'package:material_ui/material_ui.dart';

// TAB 3: PROFILE
// Student details are stored in a Map. The avatar shows the initials
// of the name, and the Edit button opens a form to change the details.
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // App palette
  static const Color indigo = Color(0xFF3F3D9E);
  static const Color violet = Color(0xFF6C63FF);
  static const Color teal = Color(0xFF14B8A6);
  static const Color amber = Color(0xFFF59E0B);
  static const Color background = Color(0xFFF5F6FA);

  // Student details stored in a Map (replace with your own details)
  Map<String, String> student = {
    'Name': 'Your Name',
    'Student ID': '2024/XXX/000',
    'Course': 'Computer Science',
    'Year': 'Year 2',
  };

  // First letters of the name, shown in the avatar
  String get initials {
    final parts = student['Name']!.trim().split(' ');
    String result = '';
    for (final part in parts) {
      if (part.isNotEmpty && result.length < 2) {
        result += part[0].toUpperCase();
      }
    }
    return result.isEmpty ? '?' : result;
  }

  IconData iconFor(String key) {
    switch (key) {
      case 'Name':
        return Icons.person;
      case 'Student ID':
        return Icons.badge;
      case 'Course':
        return Icons.school;
      default:
        return Icons.calendar_month;
    }
  }

  Color colorFor(String key) {
    switch (key) {
      case 'Name':
        return indigo;
      case 'Student ID':
        return amber;
      case 'Course':
        return teal;
      default:
        return violet;
    }
  }

  // Open the edit sheet and save the result
  Future<void> editProfile() async {
    final result = await showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => EditProfileSheet(student: student),
    );

    if (result != null && mounted) {
      setState(() {
        student = result;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Profile updated'),
          backgroundColor: teal,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final entries = student.entries.toList();

    return Container(
      color: background,
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // ---------- Header ----------
          Container(
            padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [indigo, violet],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: indigo.withValues(alpha: 0.3),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                // Avatar with a small edit badge
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 52,
                      backgroundColor: Colors.white24,
                      child: CircleAvatar(
                        radius: 46,
                        backgroundColor: Colors.white,
                        child: Text(
                          initials,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: indigo,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: InkWell(
                        onTap: editProfile,
                        borderRadius: BorderRadius.circular(20),
                        child: const CircleAvatar(
                          radius: 16,
                          backgroundColor: teal,
                          child: Icon(Icons.edit, size: 16, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  student['Name']!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  student['Student ID']!,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    InfoChip(icon: Icons.school, text: student['Course']!),
                    InfoChip(
                      icon: Icons.calendar_month,
                      text: student['Year']!,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ---------- Details card ----------
          const Padding(
            padding: EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              'Student details',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: indigo,
              ),
            ),
          ),
          Card(
            elevation: 2,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                for (int i = 0; i < entries.length; i++) ...[
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    leading: CircleAvatar(
                      backgroundColor:
                          colorFor(entries[i].key).withValues(alpha: 0.12),
                      child: Icon(
                        iconFor(entries[i].key),
                        color: colorFor(entries[i].key),
                        size: 22,
                      ),
                    ),
                    title: Text(
                      entries[i].key,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                    subtitle: Text(
                      entries[i].value,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  if (i < entries.length - 1)
                    const Divider(height: 1, indent: 72, endIndent: 16),
                ],
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ---------- Edit button ----------
          ElevatedButton.icon(
            onPressed: editProfile,
            icon: const Icon(Icons.edit),
            label: const Text('Edit Profile'),
            style: ElevatedButton.styleFrom(
              backgroundColor: indigo,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// A small rounded chip used in the header
class InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;

  const InfoChip({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

// The bottom sheet with the edit form
class EditProfileSheet extends StatefulWidget {
  final Map<String, String> student;

  const EditProfileSheet({super.key, required this.student});

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  final Map<String, TextEditingController> controllers = {};
  String? nameError;

  @override
  void initState() {
    super.initState();
    for (final entry in widget.student.entries) {
      controllers[entry.key] = TextEditingController(text: entry.value);
    }
  }

  @override
  void dispose() {
    for (final controller in controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void save() {
    if (controllers['Name']!.text.trim().isEmpty) {
      setState(() {
        nameError = 'Please enter your name';
      });
      return;
    }

    final updated = <String, String>{};
    for (final entry in controllers.entries) {
      final text = entry.value.text.trim();
      // Keep the old value if a field is left empty
      updated[entry.key] = text.isEmpty ? widget.student[entry.key]! : text;
    }
    Navigator.pop(context, updated);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Edit Profile',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3F3D9E),
              ),
            ),
            const SizedBox(height: 16),
            for (final entry in controllers.entries) ...[
              TextField(
                controller: entry.value,
                decoration: InputDecoration(
                  labelText: entry.key,
                  errorText: entry.key == 'Name' ? nameError : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF14B8A6),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Save'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}