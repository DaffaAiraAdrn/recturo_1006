import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/saved_article.dart';
import '../providers/reading_list_provider.dart';
import 'detail_page.dart';

/// Daftar bacaan (koleksi artikel tersimpan).
/// Data diambil dari ReadingListProvider (SQLite).
class ReadingListPage extends StatelessWidget {
  const ReadingListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ReadingListProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Bacaan')),
      body: _buildBody(context, provider),
    );
  }

  Widget _buildBody(BuildContext context, ReadingListProvider provider) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (provider.items.isEmpty) {
      return _buildEmpty();
    }
    return ListView.separated(
      // Jarak ke tepi layar dan antar-kartu agar tidak terlalu rapat.
      padding: const EdgeInsets.all(16),
      itemCount: provider.items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) =>
          _buildItem(context, provider.items[index]),
    );
  }

  Widget _buildItem(BuildContext context, SavedArticle item) {
    final primary = Theme.of(context).colorScheme.primary;

    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      onDismissed: (_) {
        final provider = context.read<ReadingListProvider>();
        provider.remove(item.id);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: const Text('Dihapus dari Bacaan'),
              // SnackBar yang punya action secara bawaan tidak hilang sendiri.
              // persist: false membuatnya hilang setelah 4 detik.
              persist: false,
              action: SnackBarAction(
                label: 'BATAL',
                onPressed: () => provider.restore(item),
              ),
            ),
          );
      },
      child: Card(
        // Jarak antar-kartu sudah diatur separatorBuilder.
        margin: EdgeInsets.zero,
        // Efek sentuh (ripple) ikut terpotong sesuai sudut kartu.
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              item.imageUrl,
              width: 64,
              height: 64,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 64,
                height: 64,
                color: Colors.grey.shade200,
                child: const Icon(Icons.article_outlined, color: Colors.grey),
              ),
            ),
          ),
          title: Text(
            item.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              decoration: item.isDone ? TextDecoration.lineThrough : null,
              color: item.isDone ? Colors.grey : null,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(item.authorName),
          ),
          // Ikon + teks kecil di bawahnya agar fungsi tombol jelas.
          trailing: Tooltip(
            message: item.isDone
                ? 'Tandai belum dibaca'
                : 'Tandai sudah dibaca',
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () {
                context.read<ReadingListProvider>().toggleDone(item);
              },
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item.isDone
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: item.isDone ? primary : Colors.grey,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.isDone ? 'Selesai' : 'Tandai',
                      style: TextStyle(
                        fontSize: 11,
                        color: item.isDone ? primary : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailPage(article: item.toArticle()),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmpty() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.bookmark_border, size: 64, color: Colors.grey),
            SizedBox(height: 12),
            Text(
              'Daftar bacaan masih kosong',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 4),
            Text(
              'Tekan "Simpan ke Bacaan" di halaman detail artikel '
              'untuk menyimpannya di sini.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
