import 'package:material_ui/material_ui.dart';

import '../models/task.dart';

// A reusable widget that shows ONE task as a card.
class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFEEF2FF),
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: Color(0xFFD8D5FF)),
      ),
      child: ListTile(
        dense: true,
        contentPadding: const EdgeInsets.only(left: 8, right: 4),
        leading: Checkbox(
          value: task.isCompleted,
          activeColor: const Color(0xFF3F3D9E),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
          onChanged: (value) {
            onToggle();
          },
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.isCompleted
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            color: task.isCompleted
                ? const Color(0xFF9693B0)
                : const Color(0xFF35335F),
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          color: const Color(0xFF6C63FF),
          tooltip: 'Delete task',
          onPressed: onDelete,
        ),
      ),
    );
  }
}
