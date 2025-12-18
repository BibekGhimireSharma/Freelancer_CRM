import 'package:flutter/material.dart';
import '../models/client_model.dart';
import '../data/repositories/client_repository.dart';

class ClientProvider extends ChangeNotifier {
  final ClientRepository _repository;
  String _searchQuery = '';
  ClientProvider(this._repository);

  List<ClientModel> _clients = [];
  bool _isLoading = false;

  List<ClientModel> get clients => _clients;
  bool get isLoading => _isLoading;

  // LOAD ALL CLIENTS
  Future<void> loadClients() async {
    _isLoading = true;
    notifyListeners();

    _clients = await _repository.getClients();

    _isLoading = false;
    notifyListeners();
  }

  // ADD CLIENT
  Future<void> addClient(ClientModel client) async {
    await _repository.addClient(client);
    await loadClients();
  }

  // UPDATE CLIENT (ONLY ONE — THIS IS CORRECT)
  Future<void> updateClient(ClientModel client) async {
    await _repository.updateClient(client);
    await loadClients();
  }

  // DELETE CLIENT
  Future<void> deleteClient(String id) async {
    await _repository.deleteClient(id);
    await loadClients();
  }

  void setSearchQuery(String query) {
    _searchQuery = query.toLowerCase();
    notifyListeners();
  }

  List<ClientModel> get filteredClients {
    if (_searchQuery.isEmpty) return _clients;

    return _clients.where((c) {
      return c.name.toLowerCase().contains(_searchQuery) ||
          c.email.toLowerCase().contains(_searchQuery);
    }).toList();
  }
  // GET CLIENT BY ID
  ClientModel? getClientById(String id) {
    try {
      return _clients.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }
}
