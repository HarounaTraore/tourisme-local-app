import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/site.dart';
import '../providers.dart';

class SiteDetailScreen extends ConsumerWidget {
  final TouristSite site;
  const SiteDetailScreen({super.key, required this.site});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.read(favoritesDbProvider);
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.blue.shade300,
          title: Text(
            site.name,
            style: const TextStyle(color: Colors.white),
          )),
      floatingActionButton: FutureBuilder<bool>(
        future: db.isFavorite(site.id),
        builder: (context, snap) {
          final isFav = snap.data ?? false;
          return FloatingActionButton.extended(
            onPressed: () async {
              await db.toggleFavorite(site.id);
              (context as Element).markNeedsBuild();
            },
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
            label: Text(isFav ? tr('remove_favorite') : tr('add_favorite')),
          );
        },
      ),
      body: ListView(
        children: [
          // CachedImage(imageUrl: site.imageUrl, height: 220, fit: BoxFit.cover),
          Image.asset(site.imageUrl, height: 220, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(site.name,
                    style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Chip(label: Text(site.category)),
                    const SizedBox(width: 8),
                    Chip(
                        label:
                            Text(site.price.isEmpty ? tr('free') : site.price)),
                  ],
                ),
                const SizedBox(height: 12),
                Text(site.description),
                const SizedBox(height: 12),
                if (site.openingHours.isNotEmpty)
                  Text('${tr('hours')}: ${site.openingHours}'),
                const SizedBox(height: 12),
                // GoogleMap removed
              ],
            ),
          ),
        ],
      ),
    );
  }
}
