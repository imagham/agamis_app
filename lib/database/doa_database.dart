import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/doa_model.dart';

class DoaDatabase {
  static final DoaDatabase instance = DoaDatabase._init();

  static Database? _database;

  DoaDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('doa.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE doa (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        arab TEXT,
        latin TEXT,
        meaning TEXT
      )
    ''');
  }

  Future<int> insertDoa(DoaModel doa) async {
    final db = await instance.database;

    return await db.insert('doa', doa.toMap());
  }

  Future<List<DoaModel>> getAllDoa() async {
    final db = await instance.database;

    final result = await db.query('doa');

    return result.map((e) => DoaModel.fromMap(e)).toList();
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}