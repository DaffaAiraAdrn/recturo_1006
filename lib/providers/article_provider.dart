import 'package:flutter/foundation.dart';
import '../models/article.dart';
import '../services/devto_service.dart';

enum ViewState { loading, data, empty, error }

class ArticleProvider extends ChangeNotifier {
  ArticleProvider(this._service, {String initialTag = 'flutter'})
    : _tag = initialTag;

  final DevToService _service;

  ViewState _state = ViewState.loading;
  List<Article> _recommend = [];
  List<Article> _articles = [];
  String _tag;
  String _errorMessage = '';

  ViewState get state => _state;
  List<Article> get recommend => _recommend;
  List<Article> get articles => _articles;
  String get tag => _tag;
  String get errorMessage => _errorMessage;

  Future<void> fetchAll({bool showLoading = true}) async {
    if (showLoading) {
      _state = ViewState.loading;
      notifyListeners();
    }
    try {
      final results = await Future.wait([
        _service.fetchArticles(tag: _tag, perPage: 5, top: 7),
        _service.fetchArticles(tag: _tag),
      ]);

      _recommend = results[0];
      _articles = results[1];
      _state = _articles.isEmpty ? ViewState.empty : ViewState.data;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = ViewState.error;
    }

    notifyListeners();
  }

  Future<void> changeTag(String tag) async {
    if (tag == _tag) return;
    _tag = tag;
    await fetchAll();
  }
}
