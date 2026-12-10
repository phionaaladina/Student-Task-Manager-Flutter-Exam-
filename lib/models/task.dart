// A class that describes ONE task.
// Every task has a title, a completion status, a priority and an
// optional due date. This model is shared by the Tasks, Progress
// and Profile pages, so everyone uses the same fields.
class Task {
  String title;
  bool isCompleted;
  String priority; // 'Low', 'Medium' or 'High'
  DateTime? dueDate;

  Task({
    required this.title,
    this.isCompleted = false,
    this.priority = 'Medium',
    this.dueDate,
  });
}