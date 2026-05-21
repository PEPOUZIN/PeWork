import 'package:flutter/material.dart';
import 'package:pework/features/exercise/domain/entities/exercise.dart';
import 'package:pework/features/exercise/presentation/screens/exercise_list_screen.dart';

class ExerciseDetailScreen extends StatelessWidget {
  final Exercise exercise;

  const ExerciseDetailScreen({super.key, required this.exercise});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(exercise.name, style: const TextStyle(shadows: [Shadow(blurRadius: 10, color: Colors.black)])),
              background: Container(
                color: Colors.white,
                padding: const EdgeInsets.only(top: 100, bottom: 20),
                child: exercise.imageUrl.isNotEmpty
                    ? Image.network(
                        exercise.imageUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => const Icon(Icons.fitness_center, size: 100),
                      )
                    : const Icon(Icons.fitness_center, size: 100),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoChip(
                      context,
                      'Partie du corps',
                      exercise.bodyPart,
                      Icons.accessibility_new,
                      ExerciseFilterType.bodyPart,
                    ),
                    const SizedBox(height: 8),
                    _buildInfoChip(
                      context,
                      'Muscle ciblé',
                      exercise.targetMuscle,
                      Icons.adjust,
                      ExerciseFilterType.targetMuscle,
                    ),
                    const SizedBox(height: 8),
                    _buildInfoChip(
                      context,
                      'Équipement',
                      exercise.equipment,
                      Icons.fitness_center,
                      ExerciseFilterType.equipment,
                    ),
                    const SizedBox(height: 8),
                    _buildInfoChip(
                      context,
                      'Type d\'exercice',
                      exercise.exerciseType,
                      Icons.category,
                      ExerciseFilterType.exerciseType,
                    ),
                    
                    const SizedBox(height: 24),
                    Text('À propos', style: theme.textTheme.headlineSmall),
                    const SizedBox(height: 8),
                    Text(
                      'Cet exercice cible principalement le muscle \${exercise.targetMuscle.toLowerCase()}. '
                      'Il se réalise avec \${exercise.equipment.toLowerCase()}. '
                      'Il s\'agit d\'un exercice de type \${exercise.exerciseType.toLowerCase()}.',
                      style: theme.textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(BuildContext context, String label, String value, IconData icon, ExerciseFilterType filterType) {
    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.5),
      child: ListTile(
        leading: Icon(icon),
        title: Text(label, style: const TextStyle(fontSize: 12)),
        subtitle: Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ExerciseListScreen(
                filterValue: value,
                filterType: filterType,
              ),
            ),
          );
        },
      ),
    );
  }
}
