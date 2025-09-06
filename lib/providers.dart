import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'models/site.dart';
import 'models/event.dart';
import 'services/local_db.dart';

final themeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

final sitesProvider = FutureProvider<List<TouristSite>>((ref) async {
  final jsonStr = await rootBundle.loadString('assets/data/sites.json');
  final List list = json.decode(jsonStr);
  return list.map((e) => TouristSite.fromJson(e)).toList();
});

final eventsProvider = FutureProvider<List<TouristEvent>>((ref) async {
  final jsonStr = await rootBundle.loadString('assets/data/events.json');
  final List list = json.decode(jsonStr);
  return list.map((e) => TouristEvent.fromJson(e)).toList();
});

final favoritesDbProvider = Provider<LocalDb>((ref) {
  final db = LocalDb();
  db.init();
  ref.onDispose(() => db.dispose());
  return db;
});

final favoriteIdsProvider = FutureProvider<Set<String>>((ref) async {
  final db = ref.read(favoritesDbProvider);
  final ids = await db.getFavorites();
  return ids.toSet();
});
