import 'package:sqflite/sqflite.dart';
import '../../models/client_model.dart';
import 'local_db_service.dart';

class ClientLocalDatasource {
  static const String _tableName = 'clients';

  // CREATE
  Future<void> insertClient(ClientModel client) async {
    final Database db = await LocalDbService.database;
    await db.insert(
      _tableName,
      client.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ (all)
  Future<List<ClientModel>> getAllClients() async {
    final Database db = await LocalDbService.database;
    final List<Map<String, dynamic>> maps =
    await db.query(_tableName, orderBy: 'createdAt DESC');

    return maps.map((map) => ClientModel.fromMap(map)).toList();
  }

  // READ (by id)
  Future<ClientModel?> getClientById(String id) async {
    final Database db = await LocalDbService.database;
    final List<Map<String, dynamic>> maps =
    await db.query(_tableName, where: 'id = ?', whereArgs: [id]);

    if (maps.isNotEmpty) {
      return ClientModel.fromMap(maps.first);
    }
    return null;
  }

  // UPDATE
  Future<void> updateClient(ClientModel client) async {
    final Database db = await LocalDbService.database;
    await db.update(
      _tableName,
      client.toMap(),
      where: 'id = ?',
      whereArgs: [client.id],
    );
  }

  // DELETE
  Future<void> deleteClient(String id) async {
    final Database db = await LocalDbService.database;
    await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
