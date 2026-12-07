import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/article.dart';
import '../providers/reading_list_provider.dart';

/// Halaman detail artikel. Data diterima lewat constructor (W1).
class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.article, this.heroTag});

  final Article article;

  /// Tag Hero dari widget asal (kartu atau carousel). Harus SAMA persis
  /// dengan tag di widget asal agar gambar "terbang" ke halaman ini (W6).
  final String? heroTag;

  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    return '${date.day} ${_months[date.month - 1]} ${date.year}';
  }

  Future<void> _openArticle(BuildContext context) async {
    final uri = Uri.tryParse(article.url);
    var opened = false;
    if (uri != null) {
      try {
        // Buka di peramban, bukan di dalam aplikasi.
        opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      } catch (_) {
        opened = false;
      }
    }
    // context.mounted: pastikan halaman masih ada setelah menunggu (await).
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tidak dapat membuka artikel.')),
      );
    }
  }

  Future<void> _toggleSave(BuildContext context, bool saved) async {
    final provider = context.read<ReadingListProvider>();
    // Sudah tersimpan → hapus; belum → simpan.
    if (saved) {
      await provider.remove(article.id);
    } else {
      await provider.save(article);
    }
    // Halaman mungkin sudah ditutup selama menunggu database.
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(saved ? 'Dihapus dari Bacaan' : 'Disimpan ke Bacaan'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final date = _formatDate(article.publishedAt);
    final saved = context.watch<ReadingListProvider>().isSaved(article.id);

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Artikel')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          AspectRatio(aspectRatio: 16 / 9, child: _buildImage()),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tag di kiri, reaksi dan komentar (ikon kecil) di kanan
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Wrap(
                        spacing: 4,
                        runSpacing: 4,
                        children: article.tags
                            .map(
                              (t) => Chip(
                                label: Text('#$t'),
                                labelStyle: const TextStyle(fontSize: 11),
                                // Chip dibuat sepadat mungkin:
                                padding: EdgeInsets.zero,
                                labelPadding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                ),
                                visualDensity: const VisualDensity(
                                  horizontal: -4,
                                  vertical: -4,
                                ),
                                // hilangkan ruang sentuh minimal 48 px
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Padding(
                      // sejajarkan dengan tengah chip
                      padding: const EdgeInsets.only(top: 3),
                      child: Row(
                        children: [
                          _Stat(
                            icon: Icons.favorite_border,
                            value: article.reactions,
                            tooltip: 'Reaksi',
                            color: colors.primary,
                          ),
                          const SizedBox(width: 12),
                          _Stat(
                            icon: Icons.chat_bubble_outline,
                            value: article.comments,
                            tooltip: 'Komentar',
                            color: colors.primary,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Judul
                Text(
                  article.title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                // Penulis
                Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.grey.shade300,
                      backgroundImage: article.authorAvatar.isEmpty
                          ? null
                          : NetworkImage(article.authorAvatar),
                      onBackgroundImageError: article.authorAvatar.isEmpty
                          ? null
                          : (_, _) {},
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            article.authorName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            [
                              if (date.isNotEmpty) date,
                              '${article.readingTime} menit baca',
                            ].join(' · '),
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Deskripsi
                Text(
                  article.description.isEmpty
                      ? 'Artikel ini tidak memiliki ringkasan.'
                      : article.description,
                  style: const TextStyle(fontSize: 15, height: 1.5),
                ),
                const SizedBox(height: 16),
                Divider(color: Colors.grey.shade300),
                const SizedBox(height: 8),
                // Tombol selebar layar, di antara dua garis pemisah
                SizedBox(
                  width: double.infinity,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    // Bawaan AnimatedSwitcher memakai Stack yang melonggarkan
                    // lebar anak. passthrough meneruskan lebar penuh dari
                    // SizedBox sehingga tombol tetap selebar layar.
                    layoutBuilder: (current, previous) => Stack(
                      fit: StackFit.passthrough,
                      children: [...previous, ?current],
                    ),
                    child: saved
                        ? FilledButton.tonalIcon(
                            key: const ValueKey('saved'),
                            onPressed: () => _toggleSave(context, saved),
                            icon: const Icon(Icons.bookmark_added),
                            label: const Text('Tersimpan ke bacaan'),
                          )
                        : FilledButton.icon(
                            key: const ValueKey('save'),
                            onPressed: () => _toggleSave(context, saved),
                            icon: const Icon(Icons.bookmark_border),
                            label: const Text('Simpan ke bacaan'),
                          ),
                  ),
                ),

                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _openArticle(context),
                    icon: const Icon(Icons.open_in_new),
                    label: const Text('Buka artikel'),
                  ),
                ),
                const SizedBox(height: 8),
                Divider(color: Colors.grey.shade300),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    final Widget image = article.imageUrl.isEmpty
        ? _placeholder()
        : Image.network(
            article.imageUrl,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return Container(
                color: Colors.grey.shade200,
                child: const Center(child: CircularProgressIndicator()),
              );
            },
            errorBuilder: (context, error, stackTrace) => _placeholder(),
          );

    // Tanpa heroTag (misalnya dibuka dari tempat lain), gambar tampil biasa.
    if (heroTag == null) return image;
    return Hero(tag: heroTag!, child: image);
  }

  Widget _placeholder() {
    return Container(
      color: Colors.grey.shade200,
      child: const Icon(
        Icons.image_not_supported_outlined,
        size: 48,
        color: Colors.grey,
      ),
    );
  }
}

/// Statistik ringkas: ikon kecil diikuti angka.
/// Tooltip muncul saat ditekan lama untuk menjelaskan arti ikon.
class _Stat extends StatelessWidget {
  const _Stat({
    required this.icon,
    required this.value,
    required this.tooltip,
    required this.color,
  });

  final IconData icon;
  final int value;
  final String tooltip;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 4),
          Text(
            '$value',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
