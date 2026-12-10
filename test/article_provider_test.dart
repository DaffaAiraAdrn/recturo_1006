import 'package:flutter_test/flutter_test.dart';
import 'package:recturo_1006/models/article.dart';
import 'package:recturo_1006/providers/article_provider.dart';
import 'package:recturo_1006/services/devto_service.dart';


class FakeDevToService extends DevToService {
  FakeDevToService({this.result = const [], this.error});

  final List<Article> result;
  final Exception? error;

  @override
  Future<List<Article>> fetchArticles({
    String tag =  'flutter',
    int perPage = 20,
    int? top,
  }) async {
    if (error != null) throw error!;
    return result;
  }
}

Article sampleArticle(int id) => Article(
  id: id,
  title: 'Artikel $id',
  description: '',
  imageUrl: '',
  url: '',
  publishedAt: null,
  readingTime: 3,
  reactions: 0,
  comments: 0,
  tags: const['flutter'],
  authorName: 'Penulis',
  authorAvatar: '',
);

void main() {
  test('state menjadi data saat service mengembalikan article', () async {
    final provider = ArticleProvider(
      FakeDevToService(result: [sampleArticle(1), sampleArticle(2)]),
    );
    await provider.fetchAll();

    expect(provider.state, ViewState.data);
    expect(provider.articles.length, 2);
  });

  test('state menjadi empty saat service mengembalikan list kosong', () async {
    final provider = ArticleProvider(FakeDevToService());
    await provider.fetchAll();
    expect(provider.state, ViewState.empty);
  });

  test('state menjadi error dan pesan disimpan saat service gagal', () async {
    final provider = ArticleProvider(
      FakeDevToService(
        error: Exception('Tidak ada koneksi internet. Periksa jaringan Anda.'), 
      ),
    );
    await provider.fetchAll();

    expect(provider.state, ViewState.error);
    expect(
      provider.errorMessage,
      'Tidak ada koneksi internet. Periksa jaringan Anda.',
    );
  });
}