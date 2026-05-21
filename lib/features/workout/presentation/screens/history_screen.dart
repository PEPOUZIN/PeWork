import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:pework/features/workout/data/repositories/workout_providers.dart';
import 'package:pework/features/workout/domain/entities/workout_session.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionsAsync = ref.watch(workoutSessionsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Historique des séances')),
      body: sessionsAsync.when(
        data: (sessions) => sessions.isEmpty
            ? const Center(child: Text('Aucune séance enregistrée.'))
            : ListView.builder(
                itemCount: sessions.length,
                itemBuilder: (context, index) {
                  final session = sessions[index];
                  return _SessionCard(session: session);
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Erreur: $e')),
      ),
    );
  }
}

class _SessionCard extends ConsumerWidget {
  final WorkoutSession session;
  const _SessionCard({required this.session});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final setsAsync = ref.watch(sessionSetsProvider(session.id!));
    final dateStr = DateFormat('dd/MM/yyyy HH:mm').format(session.date);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: ExpansionTile(
        title: Text('Séance du $dateStr', style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: session.note != null && session.note!.isNotEmpty ? Text(session.note!) : null,
        children: [
          setsAsync.when(
            data: (sets) {
              // Groupement par exercice
              final Map<String, List<Map<String, dynamic>>> grouped = {};
              for (var s in sets) {
                final name = s['exercise_name'] as String;
                grouped.putIfAbsent(name, () => []).add(s);
              }

              return Column(
                children: grouped.entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(entry.key, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
                        ...entry.value.map((s) => Text('  ${s['weight']}kg x ${s['reps']} reps')),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
            loading: () => const LinearProgressIndicator(),
            error: (e, s) => Text('Erreur chargement détails'),
          )
        ],
      ),
    );
  }
}
