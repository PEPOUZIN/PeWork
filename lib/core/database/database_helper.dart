import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('pework.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 5, // Version 5: Reset des tables de catégories pour assurer le seeding
      onCreate: _createDB,
      onUpgrade: _onUpgrade,
    );
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('ALTER TABLE exercises ADD COLUMN image_url TEXT NOT NULL DEFAULT ""');
    }
    if (oldVersion < 3) {
      await db.execute('ALTER TABLE exercises ADD COLUMN exercise_type TEXT NOT NULL DEFAULT "STRENGTH"');
    }
    if (oldVersion < 4) {
      await _createCategoryTables(db);
    }
    if (oldVersion < 5) {
      // On s'assure que les tables de catégories sont propres pour être re-seedées
      await db.execute('DROP TABLE IF EXISTS body_parts');
      await db.execute('DROP TABLE IF EXISTS target_muscles');
      await db.execute('DROP TABLE IF EXISTS equipments');
      await db.execute('DROP TABLE IF EXISTS exercise_types');
      await _createCategoryTables(db);
      // On vide aussi exercises pour forcer le re-seed global si besoin
      await db.execute('DELETE FROM exercises');
    }
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE exercises (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        body_part TEXT NOT NULL,
        equipment TEXT NOT NULL,
        target_muscle TEXT NOT NULL,
        image_url TEXT NOT NULL,
        exercise_type TEXT NOT NULL
      )
    ''');

    await _createCategoryTables(db);

    await db.execute('''
      CREATE TABLE workout_sessions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT NOT NULL,
        note TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE workout_sets (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        session_id INTEGER NOT NULL,
        exercise_id INTEGER NOT NULL,
        weight REAL NOT NULL,
        reps INTEGER NOT NULL,
        is_done INTEGER DEFAULT 0,
        FOREIGN KEY (session_id) REFERENCES workout_sessions (id) ON DELETE CASCADE,
        FOREIGN KEY (exercise_id) REFERENCES exercises (id)
      )
    ''');
  }

  Future _createCategoryTables(Database db) async {
    await db.execute('CREATE TABLE body_parts (name TEXT PRIMARY KEY, image_url TEXT)');
    await db.execute('CREATE TABLE target_muscles (name TEXT PRIMARY KEY, image_url TEXT)');
    await db.execute('CREATE TABLE equipments (name TEXT PRIMARY KEY, image_url TEXT)');
    await db.execute('CREATE TABLE exercise_types (name TEXT PRIMARY KEY, image_url TEXT)');
  }
}
