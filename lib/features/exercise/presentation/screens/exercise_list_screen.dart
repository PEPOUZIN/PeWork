import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pework/features/exercise/data/repositories/exercise_providers.dart';
import 'package:pework/features/workout/presentation/providers/active_workout_provider.dart';
import 'package:pework/features/exercise/domain/entities/exercise.dart';
import 'package:pework/features/exercise/presentation/screens/exercise_detail_screen.dart';

enum ExerciseFilterType { bodyPart, targetMuscle, equipment, exerciseType }

class ExerciseListScreen extends ConsumerWidget {
  final String filterValue;
  final ExerciseFilterType filterType;
  final bool isSelectionMode;
  final void Function(Exercise)? onSelect;

  const ExerciseListScreen({
    super.key,
    required this.filterValue,
    required this.filterType,
    this.isSelectionMode = false,
    this.onSelect,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exercisesAsync = _getProvider(ref);

    return Scaffold(
      appBar: AppBar(title: Text(filterValue.toUpperCase())),
      body: exercisesAsync.when(
        data: (exercises) => ListView.builder(
          itemCount: exercises.length,
          itemBuilder: (context, index) {
            final ex = exercises[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: Container(
                  width: 60,
                  height: 60,
                  color: Colors.white,
                  child: ex.imageUrl.isNotEmpty
                      ? Image.network(
                          ex.imageUrl,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => const Icon(Icons.fitness_center),
                        )
                      : const Icon(Icons.fitness_center),
                ),
                title: Text(ex.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${ex.targetMuscle} • ${ex.equipment}'),
                onTap: () {
                  if (onSelect != null) {
                    onSelect!(ex);
                  } else if (isSelectionMode) {
                    ref.read(activeWorkoutProvider.notifier).addExercise(ex);
                    Navigator.pop(context); // Close search/list
                    Navigator.pop(context); // Close category grid
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${ex.name} ajouté !'), duration: const Duration(milliseconds: 500)),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ExerciseDetailScreen(exercise: ex)),
                    );
                  }
                },
                trailing: (isSelectionMode || onSelect != null) ? const Icon(Icons.add_circle, color: Colors.green) : const Icon(Icons.chevron_right),
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Erreur: $e')),
      ),
    );
  }

  AsyncValue<List<Exercise>> _getProvider(WidgetRef ref) {
    switch (filterType) {
      case ExerciseFilterType.bodyPart:
        return ref.watch(exercisesByBodyPartProvider(filterValue));
      case ExerciseFilterType.targetMuscle:
        return ref.watch(exercisesByTargetMuscleProvider(filterValue));
      case ExerciseFilterType.equipment:
        return ref.watch(exercisesByEquipmentProvider(filterValue));
      case ExerciseFilterType.exerciseType:
        return ref.watch(exercisesByTypeProvider(filterValue));
    }
  }
}
