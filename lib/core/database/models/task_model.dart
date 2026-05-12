class TaskModel {
  final int? id;
  final String title;
  final String? description;
  final DateTime dueDate;
  final DateTime time;
  final String priority;
  final String category;
  final bool isReminderSet;
  final bool isCompleted;
  final String? calendarEventId;

  TaskModel({
    this.id,
    required this.title,
    this.description,
    required this.dueDate,
    required this.time,
    required this.priority,
    required this.category,
    required this.isReminderSet,
    this.isCompleted = false,
    this.calendarEventId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'due_date': dueDate.toIso8601String(),
      'time': time.toIso8601String(),
      'priority': priority,
      'category': category,
      'is_reminder_set': isReminderSet ? 1 : 0,
      'is_completed': isCompleted ? 1 : 0,
      'calendar_event_id': calendarEventId,
    };
  }

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      dueDate: DateTime.parse(map['due_date']),
      time: DateTime.parse(map['time']),
      priority: map['priority'],
      category: map['category'],
      isReminderSet: map['is_reminder_set'] == 1,
      isCompleted: map['is_completed'] == 1,
      calendarEventId: map['calendar_event_id'],
    );
  }

  TaskModel copyWith({
    int? id,
    String? title,
    String? description,
    DateTime? dueDate,
    DateTime? time,
    String? priority,
    String? category,
    bool? isReminderSet,
    bool? isCompleted,
    String? calendarEventId,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      time: time ?? this.time,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      isReminderSet: isReminderSet ?? this.isReminderSet,
      isCompleted: isCompleted ?? this.isCompleted,
      calendarEventId: calendarEventId ?? this.calendarEventId,
    );
  }
}
