import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'data/local/client_local_datasource.dart';
import 'data/repositories/client_repository.dart';
import 'providers/client_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final clientRepository =
  ClientRepository(ClientLocalDatasource());

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ClientProvider>(
          create: (_) => ClientProvider(clientRepository),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

