class WorkoutSet {
  final int? id;
  final int sessionId;
  final int exerciseId;
  final double weight;
  final int reps;
  final bool isDone; // Ajouté pour l'UI du tracker

  WorkoutSet({
    this.id,
    required this.sessionId,
    required this.exerciseId,
    required this.weight,
    required this.reps,
    this.isDone = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'session_id': sessionId,
      'exercise_id': exerciseId,
      'weight': weight,
      'reps': reps,
    };
  }

  factory WorkoutSet.fromMap(Map<String, dynamic> map) {
    return WorkoutSet(
      id: map['id'] as int?,
      sessionId: map['session_id'] as int,
      exerciseId: map['exercise_id'] as int,
      weight: (map['weight'] as num).toDouble(),
      reps: map['reps'] as int,
    );
  }

  WorkoutSet copyWith({double? weight, int? reps, bool? isDone}) {
    return WorkoutSet(
      id: id,
      sessionId: sessionId,
      exerciseId: exerciseId,
      weight: weight ?? this.weight,
      reps: reps ?? this.reps,
      isDone: isDone ?? this.isDone,
    );
  }
}
