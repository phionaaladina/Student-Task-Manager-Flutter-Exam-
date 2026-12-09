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
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Task input field
          TextField(
            controller: taskController,
            decoration: const InputDecoration(
              hintText: 'Enter a new task',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 10),

          // Add task button
          ElevatedButton(onPressed: submitTask, child: const Text('Add Task')),

          const SizedBox(height: 20),

          const Text(
            'My Academic Tasks',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          // Total and completed counters
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                'Total: $totalTasks',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                'Completed: $completedTasks',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Show a message when there are no tasks, otherwise the list
          Expanded(
            child: widget.tasks.isEmpty
                ? const Center(
                    child: Text('No tasks available. Add a new task!'),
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
    );
  }
}