import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';
import '../models/event.dart';

class EventsScreen extends ConsumerWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncEvents = ref.watch(eventsProvider);

    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.blue.shade300,
          title: Text(
            tr('events'),
            style: const TextStyle( color:  Colors.white),
          )
          ),
      body: asyncEvents.when(
        data: (events) {
          if (events.isEmpty) return Center(child: Text(tr('no_events')));
          return ListView.separated(
            itemCount: events.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, i) {
              final e = events[i];
              return ListTile(
                title: Text(e.title),
                subtitle: Text('${e.location} — ${e.date}'),
                trailing: const Icon(Icons.chevron_right),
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
