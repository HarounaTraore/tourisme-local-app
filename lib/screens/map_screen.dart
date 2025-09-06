import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';
import '../models/site.dart';

class MapScreen extends ConsumerWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncSites = ref.watch(sitesProvider);

    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.blue.shade300,
          title: const Text(
            'Carte',
            style: TextStyle(color: Colors.white),
          )),
      body: asyncSites.when(
        data: (sites) {
          // Affiche simplement la liste des sites au lieu de la carte
          return ListView.builder(
            itemCount: sites.length,
            itemBuilder: (context, index) {
              final site = sites[index];
              return ListTile(
                title: Text(site.name),
                subtitle: Text(site.description),
                trailing: Text('${site.lat}, ${site.lng}'),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
