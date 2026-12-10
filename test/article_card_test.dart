import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recturo_1006/models/article.dart';
import 'package:recturo_1006/widgets/article_card.dart';


void main() {
  testWidgets('ArticleCard menampilkan data dan merespons ketukan', (
    tester,
  ) async {
    var tapped = false;
    const article = Article(
      id: 1,
      title: 'Belajar Provider',
      description: '',
      imageUrl: '',
      url: '',
      publishedAt: null,
      readingTime: 5,
      reactions: 0,
      comments: 0,
      tags: ['flutter', 'dart'],
      authorName: 'Budi',
      authorAvatar: '',

    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ArticleCard(article: article, onTap: () => tapped = true),
        ),
      ),
    );

    expect(find.text('Belajar Provider'), findsOneWidget);
    expect(find.text('Budi · 5 menit baca'), findsOneWidget);
    expect(find.text('#flutter #dart'), findsOneWidget);

    await tester.tap(find.byType(ArticleCard));
    expect(tapped, isTrue);
  });
}