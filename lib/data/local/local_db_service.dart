import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class LocalDbService {
  static Database? _database;

  static const String _dbName = 'freelance_crm.db';
  static const int _dbVersion = 1;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
    );
  }

  static Future<void> _onCreate(Database db, int version) async {
    await db.execute(_createClientTable);
    await db.execute(_createProjectTable);
    await db.execute(_createPaymentTable);
  }

  // ---------- TABLES ----------

  static const String _createClientTable = '''
  CREATE TABLE clients (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT,
    phone TEXT,
    company TEXT,
    notes TEXT,
    createdAt TEXT NOT NULL
  )
  ''';

  static const String _createProjectTable = '''
  CREATE TABLE projects (
    id TEXT PRIMARY KEY,
    clientId TEXT NOT NULL,
    title TEXT NOT NULL,
    description TEXT,
    status TEXT NOT NULL,
    startDate TEXT NOT NULL,
    endDate TEXT,
    totalAmount REAL NOT NULL,
    createdAt TEXT NOT NULL
  )
  ''';

  static const String _createPaymentTable = '''
  CREATE TABLE payments (
    id TEXT PRIMARY KEY,
    projectId TEXT NOT NULL,
    amount REAL NOT NULL,
    method TEXT NOT NULL,
    paymentDate TEXT NOT NULL,
    notes TEXT,
    createdAt TEXT NOT NULL
  )
  ''';
}
