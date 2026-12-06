import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/article_provider.dart';

class TopicChips extends StatelessWidget {
  const TopicChips({super.key});

  static const _topics = [
    'flutter',
    'dart',
    'python',
    'javascript',
    'ai',
    'webdev',
  ];

  @override
  Widget build(BuildContext context) {
    final activeTag = context.watch<ArticleProvider>().tag;

    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _topics.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final topic = _topics[index];
          return ChoiceChip(
            label: Text('#$topic'),
            selected: topic == activeTag,
            onSelected: (_) => context.read<ArticleProvider>().changeTag(topic),
          );
        },
      ),
    );
  }
}
