import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../domain/repositories/restaurant_repository.dart';

class RestaurantRepositoryImpl implements RestaurantRepository {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;

    _db = await openDatabase(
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

    return _db!;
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

    await db.insert(
      'restaurants',
      {
        'name': name,
        'note': note,
        'photoPath': photoPath,
        'lat': lat,
        'lng': lng,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<List<dynamic>> getAllRestaurants() async {
    final db = await database;
    return await db.query('restaurants');
  }

  @override
  Future<void> deleteRestaurant(int id) async {
    final db = await database;
    await db.delete('restaurants', where: 'id = ?', whereArgs: [id]);
  }
}
