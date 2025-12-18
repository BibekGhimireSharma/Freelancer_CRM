import '../../models/client_model.dart';
import '../local/client_local_datasource.dart';

class ClientRepository {
  final ClientLocalDatasource _localDatasource;

  ClientRepository(this._localDatasource);

  // CREATE
  Future<void> addClient(ClientModel client) async {
    await _localDatasource.insertClient(client);
  }

  // READ
  Future<List<ClientModel>> getClients() async {
    return await _localDatasource.getAllClients();
  }

  Future<ClientModel?> getClientById(String id) async {
    return await _localDatasource.getClientById(id);
  }

  // UPDATE
  Future<void> updateClient(ClientModel client) async {
    await _localDatasource.updateClient(client);
  }

  // DELETE
  Future<void> deleteClient(String id) async {
    await _localDatasource.deleteClient(id);
  }
}
