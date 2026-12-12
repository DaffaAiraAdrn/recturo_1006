import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/article_card.dart';
import '../providers/article_provider.dart';
import '../widgets/topic_chips.dart';
import '../models/article.dart';
import '../widgets/recommend_carousel.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ArticleProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/logo.png', height: 28),
            const SizedBox(width: 10),
            const Text(
              'Recturo',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: switch (provider.state) {
        ViewState.loading => const Center(child: CircularProgressIndicator()),
        ViewState.error => _buildError(context, provider.errorMessage),
        ViewState.empty => _buildEmpty(),
        ViewState.data => RefreshIndicator(
          onRefresh: () =>
              context.read<ArticleProvider>().fetchAll(showLoading: false),
          child: ListView.builder(
            padding: const EdgeInsets.only(bottom: 16),
            itemCount: provider.articles.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return _buildHeader(context, provider.recommend);
              }
              final article = provider.articles[index - 1];
              return ArticleCard(
                article: article,
                onTap: () =>
                    _openDetail(context, article, 'list-${article.id}'),
              );
            },
          ),
        ),
      },
    );
  }

  /// Buka DetailPage dan kirim artikel lewat constructor (W1).
  /// heroTag harus sama dengan tag Hero di widget asal.
  void _openDetail(BuildContext context, Article article, String heroTag) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(article: article, heroTag: heroTag),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, List<Article> recommend) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (recommend.isNotEmpty) ...[
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Rekomendasi Minggu Ini',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          RecommendCarousel(
            articles: recommend,
            onTap: (article) =>
                _openDetail(context, article, 'carousel-${article.id}'),
          ),
          const SizedBox(height: 16),
          const Divider(indent: 16, endIndent: 16),
        ],
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Artikel Lainnya',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        const TopicChips(),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildEmpty() {
    return const Column(
      children: [
        SizedBox(height: 8),
        TopicChips(),
        Expanded(
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.description_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Belum ada artikel',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Tidak ada artikel untuk topik ini. Coba cari topik yang lain.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 64, color: Colors.red),
            const SizedBox(height: 12),
            const Text(
              'Gagal memuat artikel',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              message,
              style: const TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () => context.read<ArticleProvider>().fetchAll(),
              icon: const Icon(Icons.refresh),
              label: const Text('Coba lagi'),
            ),
          ],
        ),
      ),
    );
  }
}
