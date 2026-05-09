class StudyTask {
  final String id;
  final String title;
  final String subject;
  final int minutes;
  final String priority;
  final bool done;

  const StudyTask({
    required this.id,
    required this.title,
    required this.subject,
    required this.minutes,
    required this.priority,
    required this.done,
  });

  StudyTask copyWith({
    String? id,
    String? title,
    String? subject,
    int? minutes,
    String? priority,
    bool? done,
  }) {
    return StudyTask(
      id: id ?? this.id,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      minutes: minutes ?? this.minutes,
      priority: priority ?? this.priority,
      done: done ?? this.done,
    );
  }
}
