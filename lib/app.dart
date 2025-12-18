import 'package:flutter/material.dart';
import 'features/clients/client_list_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Freelance CRM',
      home: const ClientListScreen(),
    );
  }
}
