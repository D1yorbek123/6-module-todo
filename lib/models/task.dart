// Vazifaning muhimlik darajasi
enum TaskPriority { low, medium, high }

class Task {
  final String id;
  String title;
  TaskPriority priority;
  DateTime? deadline;
  bool isDone;
  final DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    this.priority = TaskPriority.medium,
    this.deadline,
    this.isDone = false,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'priority': priority.name,
      'deadline': deadline?.toIso8601String(),
      'isDone': isDone,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      priority: TaskPriority.values.firstWhere(
        (p) => p.name == json['priority'],
        orElse: () => TaskPriority.medium,
      ),
      deadline:
          json['deadline'] != null ? DateTime.parse(json['deadline']) : null,
      isDone: json['isDone'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
