import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance = DatabaseHelper._();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();

    return openDatabase(
      join(dbPath, "michelin_tire_companion.db"),
      version: 2,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onUpgrade(
      Database db,
      int oldVersion,
      int newVersion,
      ) async {
    if (oldVersion < 2) {
      await db.execute("""
      CREATE TABLE garage(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        brand TEXT,
        model TEXT,
        year TEXT
      )
      """);
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute("""
    CREATE TABLE cars(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      brand TEXT,
      model TEXT,
      year TEXT,
      engine TEXT,
      tireSize TEXT,
      frontPressure REAL,
      rearPressure REAL,
      michelinModel TEXT
    )
    """);

    await db.execute("""
    CREATE TABLE garage(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      brand TEXT,
      model TEXT,
      year TEXT
    )
    """);

    await db.insert("cars", {
      "brand": "Volkswagen",
      "model": "Golf VII",
      "year": "2018",
      "engine": "1.6 TDI",
      "tireSize": "205/55 R16",
      "frontPressure": 2.3,
      "rearPressure": 2.1,
      "michelinModel": "Primacy 5",
    });

    await db.insert("cars", {
      "brand": "BMW",
      "model": "320d",
      "year": "2020",
      "engine": "2.0 Diesel",
      "tireSize": "225/45 R17",
      "frontPressure": 2.4,
      "rearPressure": 2.5,
      "michelinModel": "Pilot Sport 5",
    });

    await db.insert("cars", {
      "brand": "Toyota",
      "model": "Corolla",
      "year": "2022",
      "engine": "1.8 Hybrid",
      "tireSize": "205/55 R16",
      "frontPressure": 2.2,
      "rearPressure": 2.2,
      "michelinModel": "CrossClimate 2",
    });
  }

  Future<Map<String, dynamic>?> getCar(
      String brand,
      String model,
      String year,
      ) async {
    final db = await database;

    final result = await db.query(
      "cars",
      where: "brand=? AND model=? AND year=?",
      whereArgs: [brand, model, year],
      limit: 1,
    );

    if (result.isEmpty) return null;

    return result.first;
  }

  Future<List<Map<String, dynamic>>> getGarage() async {
    final db = await database;

    return db.query(
      "garage",
      orderBy: "id DESC",
    );
  }

  Future<void> addGarageCar(
      String brand,
      String model,
      String year,
      ) async {
    final db = await database;

    await db.insert("garage", {
      "brand": brand,
      "model": model,
      "year": year,
    });
  }

  Future<void> deleteGarageCar(int id) async {
    final db = await database;

    await db.delete(
      "garage",
      where: "id=?",
      whereArgs: [id],
    );
  }

  Future<Map<String, dynamic>?> getLastGarageCar() async {
    final db = await database;

    final result = await db.query(
      "garage",
      orderBy: "id DESC",
      limit: 1,
    );

    if (result.isEmpty) return null;

    return result.first;
  }

  Future<void> clearGarage() async {
    final db = await database;

    await db.delete("garage");
  }
}