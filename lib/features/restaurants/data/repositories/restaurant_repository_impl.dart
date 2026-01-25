import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter/foundation.dart';
import '../../domain/repositories/restaurant_repository.dart';

// Implementación de repositorio usando SQLite vía sqflite

class RestaurantRepositoryImpl implements RestaurantRepository {
  static Database? _dbInstance;

  Future<Database> get database async {
    if (_dbInstance != null) return _dbInstance!;

    if (kIsWeb) {
      // Para web, usar SQLite en memoria o almacenamiento local
      _dbInstance = await openDatabase(
        'restaurants.db',
        version: 1,
        onCreate: (db, version) {
          return db.execute('''
            CREATE TABLE restaurants (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              name TEXT,
              note TEXT,
              photoPath TEXT,
              lat REAL,
              lng REAL
            );
          ''');
        },
      );
    } else {
      // Para plataformas nativas
      _dbInstance = await openDatabase(
        join(await getDatabasesPath(), 'restaurants.db'),
        version: 1,
        onCreate: (db, version) {
          return db.execute('''
            CREATE TABLE restaurants (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              name TEXT,
              note TEXT,
              photoPath TEXT,
              lat REAL,
              lng REAL
            );
          ''');
        },
      );
    }

    return _dbInstance!;
  }

  @override
  Future<void> createRestaurant({
    required String name,
    required String note,
    required String photoPath,
    required double lat,
    required double lng,
  }) async {
    final db = await database;

    await db.insert('restaurants', {
      'name': name,
      'note': note,
      'photoPath': photoPath,
      'lat': lat,
      'lng': lng,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<List<Map<String, dynamic>>> getAllRestaurants() async {
    final db = await database;
    final result = await db.query('restaurants');
    return result.map((row) => Map<String, dynamic>.from(row)).toList();
  }

  @override
  Future<void> deleteRestaurant(int id) async {
    final db = await database;
    await db.delete('restaurants', where: 'id = ?', whereArgs: [id]);
  }
}
