import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/article_card.dart';
import '../providers/article_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ArticleProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Recturo',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: switch (provider.state) {
        ViewState.loading => const Center(child: CircularProgressIndicator()),
        ViewState.error => _buildError(context, provider.errorMessage),
        ViewState.empty => _buildEmpty(),
        ViewState.data => ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: provider.articles.length,
          itemBuilder: (context, index) {
            final article = provider.articles[index];
            return ArticleCard(
              article: article,
            );
          },
        ),
      },
    );
  }

  Widget _buildEmpty() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.description_outlined, size: 64, color: Colors.grey),
          SizedBox(height: 12),
          Text(
            'Belum ada artikel',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          SizedBox(height: 4),
          Text(
            'Tidak ada artikel untuk topik ini. Coba cari topik yang lain.',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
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
