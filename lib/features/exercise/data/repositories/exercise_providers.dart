import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:pework/core/database/database_providers.dart';
import 'package:pework/features/exercise/domain/entities/exercise.dart';
import 'package:pework/features/exercise/data/repositories/exercise_repository.dart';

part 'exercise_providers.g.dart';

@riverpod
ExerciseRepository exerciseRepository(ExerciseRepositoryRef ref) {
  final dbHelper = ref.watch(databaseHelperProvider);
  return ExerciseRepository(dbHelper);
}

@riverpod
Future<List<Exercise>> allExercises(AllExercisesRef ref) {
  final repository = ref.watch(exerciseRepositoryProvider);
  return repository.getAllExercises();
}

@riverpod
Future<List<Map<String, String>>> bodyParts(BodyPartsRef ref) {
  return ref.watch(exerciseRepositoryProvider).getBodyParts();
}

@riverpod
Future<List<Map<String, String>>> targetMuscles(TargetMusclesRef ref) {
  return ref.watch(exerciseRepositoryProvider).getTargetMuscles();
}

@riverpod
Future<List<Map<String, String>>> equipments(EquipmentsRef ref) {
  return ref.watch(exerciseRepositoryProvider).getEquipments();
}

@riverpod
Future<List<Map<String, String>>> exerciseTypes(ExerciseTypesRef ref) {
  return ref.watch(exerciseRepositoryProvider).getExerciseTypes();
}

@riverpod
Future<List<Exercise>> exercisesByBodyPart(ExercisesByBodyPartRef ref, String bodyPart) {
  return ref.watch(exerciseRepositoryProvider).getExercisesByBodyPart(bodyPart);
}

@riverpod
Future<List<Exercise>> exercisesByTargetMuscle(ExercisesByTargetMuscleRef ref, String muscle) {
  return ref.watch(exerciseRepositoryProvider).getExercisesByTargetMuscle(muscle);
}

@riverpod
Future<List<Exercise>> exercisesByEquipment(ExercisesByEquipmentRef ref, String equipment) {
  return ref.watch(exerciseRepositoryProvider).getExercisesByEquipment(equipment);
}

@riverpod
Future<List<Exercise>> exercisesByType(ExercisesByTypeRef ref, String type) {
  return ref.watch(exerciseRepositoryProvider).getExercisesByType(type);
}
