import '../../../../core/database/database_helper.dart';
import '../../domain/entities/workout_session.dart';
import '../../domain/entities/workout_set.dart';

class WorkoutRepository {
  final DatabaseHelper _dbHelper;

  WorkoutRepository(this._dbHelper);

  // Enregistrer une session complète avec ses séries
  Future<int> saveWorkoutSession(WorkoutSession session, List<WorkoutSet> sets) async {
    final db = await _dbHelper.database;

    return await db.transaction((txn) async {
      // 1. Insérer la session
      final sessionId = await txn.insert('workout_sessions', session.toMap());

      // 2. Insérer toutes les séries liées à cette session
      for (var set in sets) {
        final setMap = set.toMap();
        setMap['session_id'] = sessionId; // On s'assure de l'ID généré
        await txn.insert('workout_sets', setMap);
      }

      return sessionId;
    });
  }

  // Récupérer l'historique des sessions
  Future<List<WorkoutSession>> getAllSessions() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('workout_sessions', orderBy: 'date DESC');
    return maps.map((m) => WorkoutSession.fromMap(m)).toList();
  }

  // Récupérer les séries pour une session avec le nom de l'exercice
  Future<List<Map<String, dynamic>>> getSetsForSession(int sessionId) async {
    final db = await _dbHelper.database;
    return await db.rawQuery('''
      SELECT s.*, e.name as exercise_name
      FROM workout_sets s
      JOIN exercises e ON s.exercise_id = e.id
      WHERE s.session_id = ?
    ''', [sessionId]);
  }

  // Récupérer l'historique d'un exercice spécifique pour les stats
  Future<List<Map<String, dynamic>>> getExerciseHistory(int exerciseId) async {
    final db = await _dbHelper.database;
    return await db.rawQuery('''
      SELECT ws.date, s.weight, s.reps
      FROM workout_sets s
      JOIN workout_sessions ws ON s.session_id = ws.id
      WHERE s.exercise_id = ?
      ORDER BY ws.date ASC
    ''', [exerciseId]);
  }
}
