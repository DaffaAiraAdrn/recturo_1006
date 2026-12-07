import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/saved_article.dart';

/// Mengurus database SQLite lokal (tabel saved_articles).
class DatabaseService {
  // Singleton: seluruh aplikasi memakai SATU koneksi database yang sama.
  DatabaseService._();
  static final DatabaseService instance = DatabaseService._();

  static const _table = 'saved_articles';
  Database? _db;

  /// Buka database sekali saja; panggilan berikutnya memakai yang sudah terbuka.
  Future<Database> get database async {
    return _db ??= await _open();
  }

  Future<Database> _open() async {
    // Lokasi berkas: folder database bawaan Android + nama berkas.
    final path = join(await getDatabasesPath(), 'recturo.db');
    return openDatabase(
      path,
      version: 1,
      // onCreate hanya dijalankan saat berkas database BELUM ada.
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_table (
            id INTEGER NOT NULL,
            uid TEXT NOT NULL,
            title TEXT NOT NULL,
            image_url TEXT NOT NULL,
            author_name TEXT NOT NULL,
            url TEXT NOT NULL,
            note TEXT NOT NULL DEFAULT '',
            is_done INTEGER NOT NULL DEFAULT 0,
            saved_at TEXT NOT NULL,
            PRIMARY KEY (id, uid)
          )
        ''');
      },
    );
  }

  Future<void> insert(SavedArticle article) async {
    final db = await database;
    await db.insert(
      _table,
      article.toMap(),
      // Artikel yang disimpan dua kali menimpa baris lama, tidak crash.
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> update(SavedArticle article) async {
    final db = await database;
    await db.update(
      _table,
      article.toMap(),
      where: 'id = ? AND uid = ?',
      whereArgs: [article.id, article.uid],
    );
  }

  Future<List<SavedArticle>> getAll(String uid) async {
    final db = await database;
    final rows = await db.query(
      _table,
      where: 'uid = ?',
      whereArgs: [uid],
      orderBy: 'saved_at DESC',
    );
    return rows.map(SavedArticle.fromMap).toList();
  }

  Future<void> delete(int id, String uid) async {
    final db = await database;
    await db.delete(_table, where: 'id = ? AND uid = ?', whereArgs: [id, uid]);
  }
}
