import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pework/features/exercise/presentation/widgets/category_image_helper.dart';
import 'package:pework/core/database/database_seeder.dart';
import 'package:pework/features/exercise/presentation/screens/catalog_screen.dart';
import 'package:pework/features/workout/presentation/screens/active_workout_screen.dart';
import 'package:pework/features/analytics/presentation/screens/stats_screen.dart';
import 'package:pework/features/workout/presentation/screens/history_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialisation des images des catégories
  await CategoryImageHelper.init();

  // Initialisation et Seeding de la DB au lancement
  await DatabaseSeeder.seedIfNeeded();

  runApp(
    const ProviderScope(
      child: PeWorkApp(),
    ),
  );
}

class PeWorkApp extends StatelessWidget {
  const PeWorkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PeWork - Musculation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 1; // On commence sur l'onglet Tracker par défaut

  final List<Widget> _screens = [
    const CatalogScreen(),
    const ActiveWorkoutScreen(),
    const HistoryScreen(),
    const StatsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.list), label: 'Catalogue'),
          NavigationDestination(icon: Icon(Icons.fitness_center), label: 'Séance'),
          NavigationDestination(icon: Icon(Icons.history), label: 'Historique'),
          NavigationDestination(icon: Icon(Icons.analytics), label: 'Stats'),
        ],
      ),
    );
  }
}
