class Exercise {
  final int? id;
  final String name;
  final String bodyPart;
  final String equipment;
  final String targetMuscle;
  final String imageUrl;
  final String exerciseType;

  Exercise({
    this.id,
    required this.name,
    required this.bodyPart,
    required this.equipment,
    required this.targetMuscle,
    required this.imageUrl,
    required this.exerciseType,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'body_part': bodyPart,
      'equipment': equipment,
      'target_muscle': targetMuscle,
      'image_url': imageUrl,
      'exercise_type': exerciseType,
    };
  }

  factory Exercise.fromMap(Map<String, dynamic> map) {
    return Exercise(
      id: map['id'] as int?,
      name: map['name'] as String,
      bodyPart: map['body_part'] as String,
      equipment: map['equipment'] as String,
      targetMuscle: map['target_muscle'] as String,
      imageUrl: map['image_url'] ?? '',
      exerciseType: map['exercise_type'] ?? 'STRENGTH',
    );
  }
}
