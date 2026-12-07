import 'article.dart';

/// Satu baris tabel SQLite `saved_articles` (versi 1).
class SavedArticle {
  const SavedArticle({
    required this.id,
    required this.uid,
    required this.title,
    required this.imageUrl,
    required this.authorName,
    required this.url,
    this.note = '',
    this.isDone = false,
    required this.savedAt,
  });

  final int id; // ID artikel DEV.to
  final String uid; // pemilik data ('guest' sampai Firebase dipasang)
  final String title;
  final String imageUrl;
  final String authorName;
  final String url;
  final String note; // catatan belajar, boleh kosong
  final bool isDone; // sudah selesai dibaca?
  final DateTime savedAt;

  /// Dari artikel API → baris baru yang siap disimpan.
  factory SavedArticle.fromArticle(Article article, String uid) {
    return SavedArticle(
      id: article.id,
      uid: uid,
      title: article.title,
      imageUrl: article.imageUrl,
      authorName: article.authorName,
      url: article.url,
      savedAt: DateTime.now(),
    );
  }

  /// Objek → Map untuk ditulis ke SQLite.
  /// Kunci Map = nama kolom tabel (snake_case).
  Map<String, Object?> toMap() {
    return {
      'id': id,
      'uid': uid,
      'title': title,
      'image_url': imageUrl,
      'author_name': authorName,
      'url': url,
      'note': note,
      'is_done': isDone ? 1 : 0, // SQLite tidak punya tipe bool
      'saved_at': savedAt.toIso8601String(), // SQLite tidak punya tipe tanggal
    };
  }

  /// Map dari SQLite → objek. Kebalikan dari toMap.
  factory SavedArticle.fromMap(Map<String, Object?> map) {
    return SavedArticle(
      id: map['id'] as int,
      uid: map['uid'] as String,
      title: map['title'] as String,
      imageUrl: map['image_url'] as String,
      authorName: map['author_name'] as String,
      url: map['url'] as String,
      note: map['note'] as String? ?? '',
      isDone: map['is_done'] == 1,
      savedAt: DateTime.parse(map['saved_at'] as String),
    );
  }

  /// Salinan dengan beberapa field diganti (dipakai di tugas 8: tandai selesai).
  SavedArticle copyWith({bool? isDone, String? note}) {
    return SavedArticle(
      id: id,
      uid: uid,
      title: title,
      imageUrl: imageUrl,
      authorName: authorName,
      url: url,
      note: note ?? this.note,
      isDone: isDone ?? this.isDone,
      savedAt: savedAt,
    );
  }

  /// Kembali ke Article agar bisa dibuka di DetailPage dari halaman Bacaan.
  /// Field yang tidak disimpan di SQLite diberi nilai bawaan.
  Article toArticle() {
    return Article(
      id: id,
      title: title,
      description: '',
      imageUrl: imageUrl,
      url: url,
      publishedAt: null,
      readingTime: 1,
      reactions: 0,
      comments: 0,
      tags: const [],
      authorName: authorName,
      authorAvatar: '',
    );
  }
}
