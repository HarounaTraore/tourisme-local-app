import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class LocalDb {
  Database? _db;

  Future<void> init() async {
    final dbPath = await getDatabasesPath();
    _db = await openDatabase(
      join(dbPath, 'tourisme_local.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('CREATE TABLE favorites(id TEXT PRIMARY KEY)');
      },
    );
  }

  Future<void> dispose() async {
    await _db?.close();
  }

  // 🔑 méthode de sécurité
  Future<void> _ensureDb() async {
    if (_db == null) {
      await init();
    }
  }

  Future<List<String>> getFavorites() async {
    await _ensureDb();
    final rows = await _db!.query('favorites');
    return rows.map((e) => e['id'] as String).toList();
  }

  Future<void> toggleFavorite(String id) async {
    await _ensureDb();
    final existing = await _db!.query('favorites', where: 'id = ?', whereArgs: [id]);
    if (existing.isEmpty) {
      await _db!.insert('favorites', {'id': id});
    } else {
      await _db!.delete('favorites', where: 'id = ?', whereArgs: [id]);
    }
  }

  Future<bool> isFavorite(String id) async {
    await _ensureDb();
    final existing = await _db!.query('favorites', where: 'id = ?', whereArgs: [id]);
    return existing.isNotEmpty;
  }
}
