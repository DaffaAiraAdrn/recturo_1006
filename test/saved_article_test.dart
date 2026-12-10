import 'package:flutter_test/flutter_test.dart';
import 'package:recturo_1006/models/saved_article.dart';

void main() {
  test('toMap lalu fromMap menghasilkan data yang sama', () {
    final original = SavedArticle(
      id: 7,
      uid: 'user-1',
      title: 'Belajar SQLite',
      imageUrl: '',
      authorName: 'Budi',
      url: 'https://dev.to/budi/sqlite',
      isDone: true,
      savedAt: DateTime(2026, 12, 9, 10, 30),
    );

    final map = original.toMap();
    expect(map['is_done'], 1);
    expect(map['saved_at'], '2026-12-09T10:30:00.000');
    final restored = SavedArticle.fromMap(map);
    expect(restored.id, 7);
    expect(restored.isDone, isTrue);
    expect(restored.savedAt, original.savedAt);
  });
}