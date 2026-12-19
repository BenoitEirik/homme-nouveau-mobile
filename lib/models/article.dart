class Article {
  final String id;
  final String title;
  final String? subtitle;
  final String imageUrl;
  final String? heroImageUrl;
  final List<String> tags;
  final String? date;
  final String? authorName;
  final String? authorAvatarUrl;
  final String? excerpt;
  final String? content;
  final bool isHighlighted;

  const Article({
    required this.id,
    required this.title,
    this.subtitle,
    required this.imageUrl,
    this.heroImageUrl,
    this.tags = const [],
    this.date,
    this.authorName,
    this.authorAvatarUrl,
    this.excerpt,
    this.content,
    this.isHighlighted = false,
  });
}
