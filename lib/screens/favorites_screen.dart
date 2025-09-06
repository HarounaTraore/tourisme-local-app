import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';
import 'site_detail_screen.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncSites = ref.watch(sitesProvider);
    final asyncFavIds = ref.watch(favoriteIdsProvider);

    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.blue.shade300,
          title: const Text(
            'Favoris',
            style: TextStyle(color: Colors.white),
          )),
      body: asyncSites.when(
        data: (sites) => asyncFavIds.when(
          data: (ids) {
            final favs = sites.where((s) => ids.contains(s.id)).toList();
            if (favs.isEmpty)
              return const Center(child: Text('Aucun favori pour le moment.'));
            return ListView.separated(
              itemCount: favs.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, i) {
                final site = favs[i];
                return ListTile(
                  leading: SizedBox(
                      width: 56,
                      height: 56,
                      child: Image.asset(site.imageUrl, fit: BoxFit.cover)),
                  //  child: CachedNetworkImage(imageUrl: site.imageUrl, fit: BoxFit.cover)),
                  title: Text(site.name),
                  subtitle: Text(site.category),
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => SiteDetailScreen(site: site))),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, st) => Center(child: Text('Error: $e')),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
