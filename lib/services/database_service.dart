import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDatabase();
    return _database!;
  }

  static Future<Database> initDatabase() async {
    String path = join(await getDatabasesPath(), 'dakinusa.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT,
            password TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE mountains(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            location TEXT,
            height TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE trips(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            mountain TEXT,
            trip_date TEXT,
            quota TEXT,
            cost TEXT
          )
        ''');
      },

    );
  }

  static Future<int> insertMountain(
    String name,
    String location,
    String height) async {

  final db = await database;

  return await db.insert(
    'mountains',
    {
      'name': name,
      'location': location,
      'height': height,
    },
  );
}

  // REGISTER
  static Future<int> insertUser(
      String name,
      String email,
      String password) async {

    final db = await database;

    return await db.insert(
      'users',
      {
        'name': name,
        'email': email,
        'password': password,
      },
    );
  }

  static Future<List<Map<String, dynamic>>>
    getMountains() async {

  final db = await database;

  return await db.query('mountains');
}

static Future<int> deleteMountain(
    int id) async {

  final db = await database;

  return await db.delete(
    'mountains',
    where: 'id=?',
    whereArgs: [id],
  );
}

static Future<int> updateMountain(
  int id,
  String name,
  String location,
  String height,
) async {

  final db = await database;

  return await db.update(
    'mountains',
    {
      'name': name,
      'location': location,
      'height': height,
    },
    where: 'id = ?',
    whereArgs: [id],
  );
}

static Future<int> insertTrip(
  String mountain,
  String tripDate,
  String quota,
  String cost,
) async {

  final db = await database;

  return await db.insert(
    'trips',
    {
      'mountain': mountain,
      'trip_date': tripDate,
      'quota': quota,
      'cost': cost,
    },
  );
}

static Future<List<Map<String, dynamic>>>
    getTrips() async {

  final db = await database;

  return await db.query('trips');
}

static Future<int> deleteTrip(
    int id) async {

  final db = await database;

  return await db.delete(
    'trips',
    where: 'id=?',
    whereArgs: [id],
  );
}

static Future<int> updateTrip(
  int id,
  String mountain,
  String tripDate,
  String quota,
  String cost,
) async {

  final db = await database;

  return await db.update(
    'trips',
    {
      'mountain': mountain,
      'trip_date': tripDate,
      'quota': quota,
      'cost': cost,
    },
    where: 'id=?',
    whereArgs: [id],
  );
}

  // LOGIN
  static Future<List<Map<String, dynamic>>> loginUser(
      String email,
      String password) async {

    final db = await database;

    return await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
  }
}