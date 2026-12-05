import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import '../models/article.dart';

class DevToService {
  static const _host = 'dev.to';
  static const _headers = {
    'User-Agent': 'RecturoApp/1.0',
    'Accept': 'application/vnd.forem.api-v1+json',
  };

  Future<List<Article>> fetchArticles({
    String tag = 'flutter',
    int perPage = 20,
    int? top,
  }) async {
    final query = {'tag': tag, 'per_page': '$perPage'};
    if (top != null) query['top'] = '$top';
    final uri = Uri.https(_host, '/api/articles', query);

    try {
      final response = await http
          .get(uri, headers: _headers)
          .timeout(const Duration(seconds: 10));
      if (response.statusCode != 200) {
        throw Exception('Gagal memuat artikel (kode ${response.statusCode}).');
      }
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((item) => Article.fromJson(item)).toList();
    } on TimeoutException {
      throw Exception('Server terlalu lama merespons. Coba lagi.');
    } on SocketException {
      throw Exception('Tidak ada koneksi internet. Periksa jaringan Anda.');
    }
  }
}
