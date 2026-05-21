import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/active_workout_provider.dart';
import '../../../exercise/presentation/screens/catalog_screen.dart';

class ActiveWorkoutScreen extends ConsumerWidget {
  const ActiveWorkoutScreen({super.key});

  String _formatDuration(int seconds) {
    final duration = Duration(seconds: seconds);
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final secs = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "${duration.inHours}:$minutes:$secs";
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(activeWorkoutProvider);

    if (state == null) {
      return Scaffold(
        body: Center(
          child: ElevatedButton.icon(
            onPressed: () => ref.read(activeWorkoutProvider.notifier).startWorkout(),
            icon: const Icon(Icons.play_arrow),
            label: const Text("DÉMARRER UNE SÉANCE"),
            style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(20)),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Séance en cours"),
            Text(
              "Temps : ${_formatDuration(state.elapsedSeconds)}",
              style: const TextStyle(fontSize: 14, color: Colors.orangeAccent),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          ...state.exercisesWithSets.entries.map((entry) {
            final exercise = entry.key;
            final sets = entry.value;
            return Card(
              margin: const EdgeInsets.all(8),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(exercise.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.red),
                          onPressed: () => ref.read(activeWorkoutProvider.notifier).removeExercise(exercise),
                        ),
                      ],
                    ),
                    const Divider(),
                    ...sets.asMap().entries.map((setEntry) {
                      final idx = setEntry.key;
                      final set = setEntry.value;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Text("${idx + 1}", style: const TextStyle(color: Colors.grey)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextField(
                                decoration: const InputDecoration(labelText: "kg", border: OutlineInputBorder()),
                                keyboardType: TextInputType.number,
                                onChanged: (val) => ref.read(activeWorkoutProvider.notifier).updateSet(exercise, idx, weight: double.tryParse(val)),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextField(
                                decoration: const InputDecoration(labelText: "reps", border: OutlineInputBorder()),
                                keyboardType: TextInputType.number,
                                onChanged: (val) => ref.read(activeWorkoutProvider.notifier).updateSet(exercise, idx, reps: int.tryParse(val)),
                              ),
                            ),
                            Checkbox(
                              value: set.isDone,
                              onChanged: (val) => ref.read(activeWorkoutProvider.notifier).updateSet(exercise, idx, isDone: val),
                            ),
                          ],
                        ),
                      );
                    }),
                    TextButton.icon(
                      onPressed: () => ref.read(activeWorkoutProvider.notifier).addSet(exercise),
                      icon: const Icon(Icons.add),
                      label: const Text("AJOUTER UNE SÉRIE"),
                    ),
                  ],
                ),
              ),
            );
          }),
          Padding(
            padding: const EdgeInsets.all(16),
            child: OutlinedButton.icon(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (context) => const FractionallySizedBox(
                    heightFactor: 0.9, 
                    child: CatalogScreen(isSelectionMode: true)
                  ),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text("AJOUTER UN EXERCICE"),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.black),
          onPressed: state.isSaving ? null : () async {
            await ref.read(activeWorkoutProvider.notifier).finishWorkout();
            if (context.mounted) Navigator.popUntil(context, (route) => route.isFirst);
          },
          child: state.isSaving ? const CircularProgressIndicator() : const Text("TERMINER LA SÉANCE", style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
