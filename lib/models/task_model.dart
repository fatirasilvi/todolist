class Task {
  final String id;
  final String title;
  final String category;
  final DateTime dateTime;
  final String description;
  final bool isCompleted;
  final String userId;

  Task({
    required this.id,
    required this.title,
    required this.category,
    required this.dateTime,
    required this.description,
    this.isCompleted = false,
    required this.userId,
  });

  // Convert Task to Map for Realtime Database
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'dateTime': dateTime.millisecondsSinceEpoch,
      'description': description,
      'isCompleted': isCompleted,
      'userId': userId,
    };
  }

  // Create Task from Realtime Database
  factory Task.fromMap(Map<String, dynamic> data) {
    return Task(
      id: data['id'] ?? '',
      title: data['title'] ?? '',
      category: data['category'] ?? '',
      dateTime: DateTime.fromMillisecondsSinceEpoch(data['dateTime'] ?? 0),
      description: data['description'] ?? '',
      isCompleted: data['isCompleted'] ?? false,
      userId: data['userId'] ?? '',
    );
  }

  // Create a copy with some fields changed
  Task copyWith({
    String? id,
    String? title,
    String? category,
    DateTime? dateTime,
    String? description,
    bool? isCompleted,
    String? userId,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      dateTime: dateTime ?? this.dateTime,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      userId: userId ?? this.userId,
    );
  }
}