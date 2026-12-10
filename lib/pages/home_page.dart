import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import 'profile_page.dart';
import 'progress_page.dart';
import 'tasks_page.dart';
import 'timetable_page.dart';

// The HomePage holds:
//  - the list of tasks (shared by all the tabs)
//  - the bottom tab bar
//
// It is a StatefulWidget because the tasks and the selected tab change.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // A List of Task objects - the three sample tasks
  final List<Task> tasks = [
    Task(title: 'Complete Dart assignment'),
    Task(title: 'Attend programming class'),
    Task(title: 'Read Flutter notes', isCompleted: true),
  ];

  // Which tab is showing: 0 = Tasks, 1 = Progress, 2 = Profile (int)
  int selectedTab = 0;

  // Add a new task
  void addTask(String title) {
    if (title.isNotEmpty) {
      setState(() {
        tasks.add(Task(title: title));
      });
    }
  }

  // Mark a task as completed or incomplete
  void toggleTask(int index) {
    setState(() {
      tasks[index].isCompleted = !tasks[index].isCompleted;
    });
  }

  // Delete a task from the list
  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    // A List of the pages, one for each tab
    final List<Widget> pages = [
      TasksPage(
        tasks: tasks,
        onAddTask: addTask,
        onToggleTask: toggleTask,
        onDeleteTask: deleteTask,
      ),
      ProgressPage(tasks: tasks),
      const ProfilePage(),
      const TimetablePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Task Manager'),
        centerTitle: true,
      ),

      // Show the page for the selected tab
      body: pages[selectedTab],

      // The tab bar at the bottom of the screen.

      bottomNavigationBar: NavigationBar(
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        selectedIndex: selectedTab,
        onDestinationSelected: (int index) {
          setState(() {
            selectedTab = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.checklist), label: 'Tasks'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Progress'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
          NavigationDestination(icon: Icon(Icons.note), label: 'Timetable'),
        ],
      ),
    );
  }
}
