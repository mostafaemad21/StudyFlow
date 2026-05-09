class Subject {
  final String id;
  final String name;
  final int difficulty;
  final String examDate;
  final int progress;
  final int targetGrade;

  const Subject({
    required this.id,
    required this.name,
    required this.difficulty,
    required this.examDate,
    required this.progress,
    required this.targetGrade,
  });

  Subject copyWith({
    String? id,
    String? name,
    int? difficulty,
    String? examDate,
    int? progress,
    int? targetGrade,
  }) {
    return Subject(
      id: id ?? this.id,
      name: name ?? this.name,
      difficulty: difficulty ?? this.difficulty,
      examDate: examDate ?? this.examDate,
      progress: progress ?? this.progress,
      targetGrade: targetGrade ?? this.targetGrade,
    );
  }

  int get predictedGrade {
    final value = progress * 0.62 + targetGrade * 0.28 + (6 - difficulty) * 2;
    return value.clamp(0, 100).round();
  }
}
