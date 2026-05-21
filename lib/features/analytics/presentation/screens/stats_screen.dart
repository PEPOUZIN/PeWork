import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:pework/features/exercise/domain/entities/exercise.dart';
import 'package:pework/features/analytics/presentation/providers/stats_providers.dart';
import 'package:intl/intl.dart';
import 'package:pework/features/exercise/presentation/screens/catalog_screen.dart';

class StatsScreen extends ConsumerStatefulWidget {
  const StatsScreen({super.key});

  @override
  ConsumerState<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends ConsumerState<StatsScreen> {
  Exercise? _selectedExercise;

  void _selectExercise() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CatalogScreen(
          onSelect: (exercise) {
            setState(() => _selectedExercise = exercise);
            Navigator.pop(context); // Ferme la liste des exercices
            if (Navigator.canPop(context)) Navigator.pop(context); // Ferme le catalogue si ouvert via Navigator
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Progression")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Sélecteur d'exercice visuel
            InkWell(
              onTap: _selectExercise,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Theme.of(context).colorScheme.primary.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        _selectedExercise?.name ?? "Rechercher un exercice...",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: _selectedExercise != null ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, size: 16),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            if (_selectedExercise != null)
              Expanded(
                child: Consumer(
                  builder: (context, ref, child) {
                    final statsAsync = ref.watch(exerciseVolumeHistoryProvider(_selectedExercise!.id!));
                    return statsAsync.when(
                      data: (data) {
                        if (data.isEmpty) return const Center(child: Text("Aucune séance enregistrée pour cet exercice"));
                        
                        final sortedDates = data.keys.toList()..sort();
                        final spots = sortedDates.asMap().entries.map((e) {
                          return FlSpot(e.key.toDouble(), data[e.value]!);
                        }).toList();

                        return Column(
                          children: [
                            Text("Volume Total (kg)", style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 16),
                            Expanded(
                              child: LineChart(
                                LineChartData(
                                  gridData: const FlGridData(show: true, drawVerticalLine: false),
                                  titlesData: FlTitlesData(
                                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40)),
                                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                    bottomTitles: AxisTitles(
                                      sideTitles: SideTitles(
                                        showTitles: true,
                                        getTitlesWidget: (value, meta) {
                                          if (value.toInt() >= 0 && value.toInt() < sortedDates.length) {
                                            return Padding(
                                              padding: const EdgeInsets.only(top: 8.0),
                                              child: Text(
                                                DateFormat('dd/MM').format(sortedDates[value.toInt()]),
                                                style: const TextStyle(fontSize: 10),
                                              ),
                                            );
                                          }
                                          return const Text('');
                                        },
                                      ),
                                    ),
                                  ),
                                  borderData: FlBorderData(show: false),
                                  lineBarsData: [
                                    LineChartBarData(
                                      spots: spots,
                                      isCurved: true,
                                      color: Colors.orange,
                                      barWidth: 4,
                                      dotData: const FlDotData(show: true),
                                      belowBarData: BarAreaData(
                                        show: true,
                                        color: Colors.orange.withOpacity(0.2),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (e, s) => Text("Erreur: $e"),
                    );
                  },
                ),
              )
            else
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.analytics_outlined, size: 80, color: Colors.grey.withOpacity(0.3)),
                      const SizedBox(height: 16),
                      const Text("Sélectionnez un exercice pour voir l'évolution"),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
