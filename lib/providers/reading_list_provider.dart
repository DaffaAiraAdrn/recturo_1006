import 'package:flutter/foundation.dart';

import '../models/article.dart';
import '../models/saved_article.dart';
import '../services/database_service.dart';

class ReadingListProvider extends ChangeNotifier {
  ReadingListProvider(this._db);

  final DatabaseService _db;
  String _uid = 'guest';

  List<SavedArticle> _items = [];
  bool _isLoading = false;

  List<SavedArticle> get items => _items;
  bool get isLoading => _isLoading;

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    try {
      _items = await _db.getAll(_uid);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setUid(String? uid) {
    final newUid = uid ?? 'guest';
    if (newUid == _uid) return;
    _uid = newUid;
    _items = [];
    Future.microtask(load);
  }

  bool isSaved(int id) {
    return _items.any((item) => item.id == id);
  }

  Future<void> save(Article article) async {
    final saved = SavedArticle.fromArticle(article, _uid);
    await _db.insert(saved);
    // Buang versi lama (jika ada), lalu taruh yang baru di paling atas.
    _items.removeWhere((item) => item.id == saved.id);
    _items = [saved, ..._items];
    notifyListeners();
  }

  Future<void> remove(int id) async {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
    await _db.delete(id, _uid);
  }

  Future<void> toggleDone(SavedArticle item) async {
    final updated = item.copyWith(isDone: !item.isDone);
    final index = _items.indexWhere((e) => e.id == item.id);
    if (index != -1) {
      _items[index] = updated;
      notifyListeners();
    }
    await _db.update(updated);
  }

  Future<void> restore(SavedArticle item) async {
    await _db.insert(item);
    _items = [..._items, item];
    _items.sort((a, b) => b.savedAt.compareTo(a.savedAt));
    notifyListeners();
  }
}
