class WorkoutSession {
  final int? id;
  final DateTime date;
  final String? note;

  WorkoutSession({
    this.id,
    required this.date,
    this.note,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'note': note,
    };
  }

  factory WorkoutSession.fromMap(Map<String, dynamic> map) {
    return WorkoutSession(
      id: map['id'] as int?,
      date: DateTime.parse(map['date'] as String),
      note: map['note'] as String?,
    );
  }
}
