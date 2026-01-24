import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../../features/restaurants/domain/entities/restaurant.dart';

class LocalDatabase {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;

    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();

    return await openDatabase(
      join(dbPath, "restaurants.db"),
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE restaurants (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            note TEXT,
            photoPath TEXT,
            latitude REAL,
            longitude REAL,
            createdAt TEXT NOT NULL
          )
        ''');
      },
    );
  }

  // GUARDAR restaurante
  Future<int> saveRestaurant(Restaurant restaurant) async {
    final db = await database;
    return await db.insert("restaurants", restaurant.toMap());
  }

  // OBTENER todos
  Future<List<Restaurant>> getAllRestaurants() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query("restaurants");

    return maps.map((e) => Restaurant.fromMap(e)).toList();
  }

  // ELIMINAR
  Future<void> deleteRestaurant(int id) async {
    final db = await database;
    await db.delete(
      "restaurants",
      where: "id = ?",
      whereArgs: [id],
    );
  }
}
