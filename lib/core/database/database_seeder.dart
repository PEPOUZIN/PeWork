import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
import 'package:pework/core/database/database_helper.dart';

class DatabaseSeeder {
  static Future<void> seedIfNeeded() async {
    final db = await DatabaseHelper.instance.database;

    // Seed each category table if empty
    await _seedTableIfEmpty(db, 'body_parts', 'flutter_assets/bodyparts.json');
    await _seedTableIfEmpty(db, 'target_muscles', 'flutter_assets/muscles.json');
    await _seedTableIfEmpty(db, 'equipments', 'flutter_assets/equipments.json');
    await _seedTableIfEmpty(db, 'exercise_types', 'flutter_assets/exercisetypes.json');

    // Seed exercises if empty
    final countResult = await db.rawQuery('SELECT COUNT(*) FROM exercises');
    final count = Sqflite.firstIntValue(countResult) ?? 0;

    if (count == 0) {
      print("Starting exercise seeding...");
      try {
        final String response = await rootBundle.loadString('flutter_assets/exercises.json');
        final Map<String, dynamic> jsonResponse = json.decode(response);
        final List<dynamic> data = jsonResponse['data'];

        Batch batch = db.batch();
        for (var item in data) {
          batch.insert('exercises', {
            'name': item['name'],
            'body_part': (item['bodyParts'] as List).isNotEmpty ? item['bodyParts'][0] : 'N/A',
            'equipment': (item['equipments'] as List).isNotEmpty ? item['equipments'][0] : 'N/A',
            'target_muscle': (item['targetMuscles'] as List).isNotEmpty ? item['targetMuscles'][0] : 'N/A',
            'image_url': item['imageUrl'] ?? '',
            'exercise_type': item['exerciseType'] ?? 'STRENGTH',
          });
        }
        await batch.commit(noResult: true);
        print("Exercise seeding completed (\${data.length} exercises added).");
      } catch (e) {
        print("Error seeding exercises: \$e");
      }
    }
  }

  static Future<void> _seedTableIfEmpty(Database db, String tableName, String assetPath) async {
    // Corrected the rawQuery to use the variable properly without incorrect escaping
    final countResult = await db.rawQuery('SELECT COUNT(*) FROM ' + tableName);
    final count = Sqflite.firstIntValue(countResult) ?? 0;

    if (count == 0) {
      print("Seeding \$tableName from \$assetPath...");
      try {
        final String response = await rootBundle.loadString(assetPath);
        final Map<String, dynamic> jsonResponse = json.decode(response);
        final List<dynamic> data = jsonResponse['data'];

        Batch batch = db.batch();
        for (var item in data) {
          batch.insert(tableName, {
            'name': item['name'],
            'image_url': item['imageUrl'] ?? '',
          }, conflictAlgorithm: ConflictAlgorithm.replace);
        }
        await batch.commit(noResult: true);
        print("Seeded \$tableName with \${data.length} items.");
      } catch (e) {
        print("Error seeding \$tableName from \$assetPath: \$e");
      }
    }
  }
}
