import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/workout_session.dart';
import '../../domain/entities/workout_set.dart';
import '../../../exercise/domain/entities/exercise.dart';
import '../../data/repositories/workout_providers.dart';

part 'active_workout_provider.g.dart';

class ActiveWorkoutState {
  final WorkoutSession session;
  final Map<Exercise, List<WorkoutSet>> exercisesWithSets;
  final bool isSaving;
  final int elapsedSeconds;

  ActiveWorkoutState({
    required this.session,
    required this.exercisesWithSets,
    this.isSaving = false,
    this.elapsedSeconds = 0,
  });

  ActiveWorkoutState copyWith({
    WorkoutSession? session,
    Map<Exercise, List<WorkoutSet>>? exercisesWithSets,
    bool? isSaving,
    int? elapsedSeconds,
  }) {
    return ActiveWorkoutState(
      session: session ?? this.session,
      exercisesWithSets: exercisesWithSets ?? this.exercisesWithSets,
      isSaving: isSaving ?? this.isSaving,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
    );
  }
}

@riverpod
class ActiveWorkout extends _$ActiveWorkout {
  Timer? _timer;

  @override
  ActiveWorkoutState? build() {
    ref.onDispose(() => _timer?.cancel());
    return null;
  }

  void startWorkout() {
    state = ActiveWorkoutState(
      session: WorkoutSession(date: DateTime.now()),
      exercisesWithSets: {},
    );
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state != null) {
        state = state!.copyWith(elapsedSeconds: state!.elapsedSeconds + 1);
      }
    });
  }

  void addExercise(Exercise exercise) {
    if (state == null) return;
    final currentMap = Map<Exercise, List<WorkoutSet>>.from(state!.exercisesWithSets);
    if (!currentMap.containsKey(exercise)) {
      currentMap[exercise] = [
        WorkoutSet(sessionId: 0, exerciseId: exercise.id!, weight: 0, reps: 0)
      ];
      state = state!.copyWith(exercisesWithSets: currentMap);
    }
  }

  void addSet(Exercise exercise) {
    if (state == null) return;
    final currentMap = Map<Exercise, List<WorkoutSet>>.from(state!.exercisesWithSets);
    final sets = List<WorkoutSet>.from(currentMap[exercise] ?? []);
    
    final lastSet = sets.isNotEmpty ? sets.last : WorkoutSet(sessionId: 0, exerciseId: exercise.id!, weight: 0, reps: 0);
    sets.add(WorkoutSet(
      sessionId: 0,
      exerciseId: exercise.id!,
      weight: lastSet.weight,
      reps: lastSet.reps,
    ));
    
    currentMap[exercise] = sets;
    state = state!.copyWith(exercisesWithSets: currentMap);
  }

  void updateSet(Exercise exercise, int index, {double? weight, int? reps, bool? isDone}) {
    if (state == null) return;
    final currentMap = Map<Exercise, List<WorkoutSet>>.from(state!.exercisesWithSets);
    final sets = List<WorkoutSet>.from(currentMap[exercise] ?? []);
    
    sets[index] = sets[index].copyWith(
      weight: weight,
      reps: reps,
      isDone: isDone,
    );

    currentMap[exercise] = sets;
    state = state!.copyWith(exercisesWithSets: currentMap);
  }

  void removeExercise(Exercise exercise) {
    if (state == null) return;
    final currentMap = Map<Exercise, List<WorkoutSet>>.from(state!.exercisesWithSets);
    currentMap.remove(exercise);
    state = state!.copyWith(exercisesWithSets: currentMap);
  }

  Future<void> finishWorkout() async {
    if (state == null) return;
    state = state!.copyWith(isSaving: true);
    
    final repository = ref.read(workoutRepositoryProvider);
    final allSets = state!.exercisesWithSets.values.expand((e) => e).toList();
    
    await repository.saveWorkoutSession(state!.session, allSets);
    
    _timer?.cancel();
    ref.invalidate(workoutSessionsProvider);
    state = null;
  }
}
