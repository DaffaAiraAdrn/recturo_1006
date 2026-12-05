class Article {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final String url;
  final DateTime? publishedAt;
  final int readingTime;
  final int reactions;
  final int comments;
  final List<String> tags;
  final String authorName;
  final String authorAvatar;

  const Article({
    required this.id, 
    required this.title, 
    required this.description, 
    required this.imageUrl, 
    required this.url, 
    required this.publishedAt, 
    required this.readingTime, 
    required this.reactions, 
    required this.comments, 
    required this.tags, 
    required this.authorName, 
    required this.authorAvatar
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>?;
    final published = json['published_at'] as String?;

    return Article(
      id: json['id'] as int,
      title: json['title'] ?? 'Tanpa Judul',
      description: json['description'] ?? '',
      imageUrl: json['cover_image'] ?? json['social_image'] ?? '',
      url: json['url'] ?? '',
      publishedAt: published == null ? null: DateTime.tryParse(published),
      readingTime: (json['reading_time_minutes'] as num?)?.toInt() ?? 1,
      reactions: (json['positive_reactions_count'] as num?)?.toInt() ?? 0,
      comments: (json['comment_count'] as num?)?.toInt() ?? 0,
      tags: _parseTags(json['tag_list']),
      authorName: user?['name'] ?? 'Anonim',
      authorAvatar: user?['profile_image'] ?? '',
    );
  }
  static List<String> _parseTags(dynamic raw) {
    if (raw is List) {
      return raw.map((e) => e.toString()).toList();
    }
    if(raw is String){
      return raw
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty  )
          .toList();
    }
    return [];

  }
  
    



  
}