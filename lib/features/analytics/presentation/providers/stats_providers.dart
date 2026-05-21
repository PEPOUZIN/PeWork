import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../workout/data/repositories/workout_providers.dart';

part 'stats_providers.g.dart';

@riverpod
Future<Map<DateTime, double>> exerciseVolumeHistory(ExerciseVolumeHistoryRef ref, int exerciseId) async {
  final repository = ref.watch(workoutRepositoryProvider);
  final history = await repository.getExerciseHistory(exerciseId);

  // Regrouper par date et calculer le volume total (Poids * Reps)
  final Map<DateTime, double> volumeByDate = {};

  for (var row in history) {
    final date = DateTime.parse(row['date'] as String);
    // On normalise la date à minuit pour grouper par jour
    final day = DateTime(date.year, date.month, date.day);
    final weight = (row['weight'] as num).toDouble();
    final reps = row['reps'] as int;
    final volume = weight * reps;

    volumeByDate[day] = (volumeByDate[day] ?? 0) + volume;
  }

  return volumeByDate;
}
