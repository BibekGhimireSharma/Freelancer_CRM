import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/client_provider.dart';
import 'add_edit_client_screen.dart';
import 'client_detail_screen.dart';

class ClientListScreen extends StatefulWidget {
  const ClientListScreen({super.key});

  @override
  State<ClientListScreen> createState() => _ClientListScreenState();
}

class _ClientListScreenState extends State<ClientListScreen> {
  @override
  void initState() {
    super.initState();
    // Load clients after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ClientProvider>().loadClients();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ClientProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Clients'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search clients...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                context.read<ClientProvider>().setSearchQuery(value);
              },
            ),
          ),
        ),
      ),
      body: _buildBody(provider),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Navigate to Add Client screen
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEditClientScreen(),
            ),
          );

          // Reload clients when coming back
          context.read<ClientProvider>().loadClients();
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody(ClientProvider provider) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final clients = provider.filteredClients;

    if (clients.isEmpty) {
      return const Center(child: Text('No clients found'));
    }

    return ListView.separated(
      itemCount: clients.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final client = clients[index];

        return ListTile(
          title: Text(client.name),
          subtitle: Text(client.email),
          onTap: () async {
            // Open Client Detail screen
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ClientDetailScreen(client: client),
              ),
            );

            // Reload when returning
            context.read<ClientProvider>().loadClients();
          },
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => _confirmDelete(context, client.id),
          ),
        );
      },
    );
  }

  void _confirmDelete(BuildContext context, String clientId) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Client'),
        content: const Text('Are you sure you want to delete this client?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<ClientProvider>().deleteClient(clientId);
              Navigator.pop(context);
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
