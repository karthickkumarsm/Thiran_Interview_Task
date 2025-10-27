class Task {
  final String title;
  final String? description;
  final DateTime date;
  final DateTime startTime;
  final DateTime endTime;
  final String category;

  Task({
    required this.title,
    this.description,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.category,
  });
}
