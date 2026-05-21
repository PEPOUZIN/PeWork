import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pework/features/exercise/data/repositories/exercise_providers.dart';
import 'package:pework/features/exercise/presentation/screens/exercise_list_screen.dart';
import 'package:pework/features/exercise/domain/entities/exercise.dart';
import 'package:pework/features/exercise/presentation/screens/exercise_detail_screen.dart';

class CatalogScreen extends ConsumerStatefulWidget {
  final bool isSelectionMode;
  final void Function(Exercise)? onSelect;

  const CatalogScreen({
    super.key,
    this.isSelectionMode = false,
    this.onSelect,
  });

  @override
  ConsumerState<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends ConsumerState<CatalogScreen> with SingleTickerProviderStateMixin {
  String _searchQuery = '';
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isSelectionMode || widget.onSelect != null ? 'Choisir un exercice' : 'Catalogue'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(110),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Rechercher...',
                    prefixIcon: const Icon(Icons.search),
                    isDense: true,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                    filled: true,
                    fillColor: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
                  ),
                  onChanged: (value) => setState(() => _searchQuery = value.toLowerCase()),
                ),
              ),
              if (_searchQuery.isEmpty)
                TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  tabs: const [
                    Tab(text: 'CORPS'),
                    Tab(text: 'MUSCLES'),
                    Tab(text: 'MATÉRIEL'),
                    Tab(text: 'TYPES'),
                  ],
                ),
            ],
          ),
        ),
      ),
      body: _searchQuery.isNotEmpty
          ? _buildSearchResults()
          : TabBarView(
              controller: _tabController,
              children: [
                _buildGrid(ref.watch(bodyPartsProvider), ExerciseFilterType.bodyPart),
                _buildGrid(ref.watch(targetMusclesProvider), ExerciseFilterType.targetMuscle),
                _buildGrid(ref.watch(equipmentsProvider), ExerciseFilterType.equipment),
                _buildGrid(ref.watch(exerciseTypesProvider), ExerciseFilterType.exerciseType),
              ],
            ),
    );
  }

  Widget _buildGrid(AsyncValue<List<Map<String, String>>> itemsAsync, ExerciseFilterType filterType) {
    return itemsAsync.when(
      data: (items) => GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.3,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          final String name = item['name'] ?? 'N/A';
          final String imageUrl = item['imageUrl'] ?? '';

          return InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ExerciseListScreen(
                  filterValue: name,
                  filterType: filterType,
                  isSelectionMode: widget.isSelectionMode,
                  onSelect: widget.onSelect,
                ),
              ),
            ),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  imageUrl.isNotEmpty
                      ? Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            color: Colors.grey[800],
                            child: const Icon(Icons.fitness_center, size: 40),
                          ),
                        )
                      : Container(
                          color: Colors.grey[800],
                          child: const Icon(Icons.fitness_center, size: 40),
                        ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                      ),
                    ),
                  ),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        name.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(child: Text('Erreur: $e')),
    );
  }

  Widget _buildSearchResults() {
    final exercisesAsync = ref.watch(allExercisesProvider);
    return exercisesAsync.when(
      data: (exercises) {
        final filtered = exercises.where((e) => e.name.toLowerCase().contains(_searchQuery)).toList();
        return ListView.builder(
          itemCount: filtered.length,
          itemBuilder: (context, index) {
            final ex = filtered[index];
            return ListTile(
              leading: Container(
                width: 50,
                height: 50,
                color: Colors.white,
                child: ex.imageUrl.isNotEmpty
                    ? Image.network(
                        ex.imageUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => const Icon(Icons.fitness_center),
                      )
                    : const Icon(Icons.fitness_center),
              ),
              title: Text(ex.name),
              subtitle: Text(ex.bodyPart),
              onTap: () {
                if (widget.onSelect != null) {
                  widget.onSelect!(ex);
                } else {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => ExerciseDetailScreen(exercise: ex)));
                }
              },
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(child: Text('Erreur: $e')),
    );
  }
}
