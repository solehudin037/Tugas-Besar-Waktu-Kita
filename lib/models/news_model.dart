class News {
  final String id;
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final String source;
  final String author;
  final DateTime publishedAt;
  final String category;
  final String url;
  bool isFavorite;

  News({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.source,
    required this.author,
    required this.publishedAt,
    required this.category,
    required this.url,
    this.isFavorite = false,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    String sourceName = '';
    if (json['source'] is String) {
      sourceName = json['source'];
    } else if (json['source'] is Map && json['source'] != null) {
      sourceName = json['source']['name'] ?? '';
    }
    return News(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      content: json['content'] ?? '',
      imageUrl: json['imageUrl'] ?? json['urlToImage'] ?? '',
      source: sourceName,
      author: json['author'] ?? '',
      publishedAt: DateTime.parse(json['publishedAt'] ?? DateTime.now().toString()),
      category: json['category'] ?? 'general',
      url: json['url'] ?? '',
    );
  }
}