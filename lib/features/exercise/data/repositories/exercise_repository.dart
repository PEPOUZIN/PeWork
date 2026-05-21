import '../../../../core/database/database_helper.dart';
import '../../domain/entities/exercise.dart';

class ExerciseRepository {
  final DatabaseHelper _dbHelper;

  ExerciseRepository(this._dbHelper);

  Future<List<Exercise>> getAllExercises() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('exercises', orderBy: 'name ASC');
    
    return List.generate(maps.length, (i) {
      return Exercise.fromMap(maps[i]);
    });
  }

  Future<List<Map<String, String>>> getBodyParts() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('body_parts', orderBy: 'name ASC');
    return maps.map((m) => {
      'name': m['name'] as String,
      'imageUrl': m['image_url'] as String,
    }).toList();
  }

  Future<List<Map<String, String>>> getTargetMuscles() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('target_muscles', orderBy: 'name ASC');
    return maps.map((m) => {
      'name': m['name'] as String,
      'imageUrl': m['image_url'] as String,
    }).toList();
  }

  Future<List<Map<String, String>>> getEquipments() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('equipments', orderBy: 'name ASC');
    return maps.map((m) => {
      'name': m['name'] as String,
      'imageUrl': m['image_url'] as String,
    }).toList();
  }

  Future<List<Map<String, String>>> getExerciseTypes() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('exercise_types', orderBy: 'name ASC');
    return maps.map((m) => {
      'name': m['name'] as String,
      'imageUrl': m['image_url'] as String,
    }).toList();
  }

  Future<List<Exercise>> getExercisesByBodyPart(String bodyPart) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'exercises',
      where: 'body_part = ?',
      whereArgs: [bodyPart],
      orderBy: 'name ASC',
    );
    
    return List.generate(maps.length, (i) {
      return Exercise.fromMap(maps[i]);
    });
  }

  Future<List<Exercise>> getExercisesByTargetMuscle(String muscle) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'exercises',
      where: 'target_muscle = ?',
      whereArgs: [muscle],
      orderBy: 'name ASC',
    );
    return maps.map((m) => Exercise.fromMap(m)).toList();
  }

  Future<List<Exercise>> getExercisesByEquipment(String equipment) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'exercises',
      where: 'equipment = ?',
      whereArgs: [equipment],
      orderBy: 'name ASC',
    );
    return maps.map((m) => Exercise.fromMap(m)).toList();
  }

  Future<List<Exercise>> getExercisesByType(String type) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'exercises',
      where: 'exercise_type = ?',
      whereArgs: [type],
      orderBy: 'name ASC',
    );
    return maps.map((m) => Exercise.fromMap(m)).toList();
  }
}
