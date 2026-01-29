class TodoModel {
  final String id;
  final String title;
  final bool isDone;
  final DateTime? scheduledAt;

  TodoModel({
    required this.id,
    required this.title,
    this.isDone = false,
    this.scheduledAt,
  });

  TodoModel copyWith({
    String? id,
    String? title,
    bool? isDone,
    DateTime? scheduledAt,
  }) {
    return TodoModel(
      id: id ?? this.id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
      scheduledAt: scheduledAt ?? this.scheduledAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isDone': isDone,
      'scheduledAt': scheduledAt?.toIso8601String(),
    };
  }

  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'],
      title: json['title'],
      isDone: json['isDone'] ?? false,
      scheduledAt: json['scheduledAt'] != null
          ? DateTime.parse(json['scheduledAt'])
          : null,
    );
  }
}
