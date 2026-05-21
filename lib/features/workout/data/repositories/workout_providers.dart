import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:pework/core/database/database_providers.dart';
import 'package:pework/features/workout/domain/entities/workout_session.dart';
import 'package:pework/features/workout/data/repositories/workout_repository.dart';

part 'workout_providers.g.dart';

@riverpod
WorkoutRepository workoutRepository(WorkoutRepositoryRef ref) {
  final dbHelper = ref.watch(databaseHelperProvider);
  return WorkoutRepository(dbHelper);
}

@riverpod
Future<List<WorkoutSession>> workoutSessions(WorkoutSessionsRef ref) {
  final repository = ref.watch(workoutRepositoryProvider);
  return repository.getAllSessions();
}

@riverpod
Future<List<Map<String, dynamic>>> sessionSets(SessionSetsRef ref, int sessionId) {
  return ref.watch(workoutRepositoryProvider).getSetsForSession(sessionId);
}
