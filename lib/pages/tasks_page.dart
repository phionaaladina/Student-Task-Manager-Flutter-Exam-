import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../widgets/task_tile.dart';

// TAB 1: TASKS
//
// This page shows the task list and the form for adding a task.
// The tasks themselves are stored in HomePage, which passes them in
// together with the functions to call when something changes.
class TasksPage extends StatefulWidget {
  final List<Task> tasks;
  final void Function(String title) onAddTask;
  final void Function(int index) onToggleTask;
  final void Function(int index) onDeleteTask;

  const TasksPage({
    super.key,
    required this.tasks,
    required this.onAddTask,
    required this.onToggleTask,
    required this.onDeleteTask,
  });

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  static const Color _indigo = Color(0xFF3F3D9E);
  static const Color _violet = Color(0xFF6C63FF);
  static const Color _background = Color(0xFFF5F6FA);

  // Reads the text typed into the TextField
  final TextEditingController taskController = TextEditingController();

  // Total number of tasks
  int get totalTasks => widget.tasks.length;

  // Number of tasks that are completed
  int get completedTasks =>
      widget.tasks.where((task) => task.isCompleted).length;

  void submitTask() {
    widget.onAddTask(taskController.text);
    taskController.clear();
  }

  @override
  void dispose() {
    taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _background,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
        child: Column(
          children: [
            TextField(
              controller: taskController,
              decoration: const InputDecoration(
                hintText: 'Enter a new task',
                prefixIcon: Icon(Icons.edit_note, color: _violet),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                  borderSide: BorderSide(color: Color(0xFFD8D5F5)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                  borderSide: BorderSide(color: _indigo, width: 1.5),
                ),
              ),
              onSubmitted: (_) => submitTask(),
            ),
            const SizedBox(height: 10),
            FilledButton.icon(
              onPressed: submitTask,
              icon: const Icon(Icons.add, size: 19),
              label: const Text('Add Task'),
              style: FilledButton.styleFrom(
                backgroundColor: _indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 11,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'My Academic Tasks',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: _indigo,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total: $totalTasks',
                  style: const TextStyle(
                    color: _indigo,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Completed: $completedTasks',
                  style: const TextStyle(
                    color: _violet,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: widget.tasks.isEmpty
                  ? const Center(
                      child: Text(
                        'No tasks available. Add a new task!',
                        style: TextStyle(color: Color(0xFF777493)),
                      ),
                    )
                  : ListView.builder(
                      itemCount: widget.tasks.length,
                      itemBuilder: (context, index) {
                        return TaskTile(
                          task: widget.tasks[index],
                          onToggle: () => widget.onToggleTask(index),
                          onDelete: () => widget.onDeleteTask(index),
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
