class News {
  final String? author;
  final String title;
  final String description;
  final String? url;
  final String? urlToImage;
  final DateTime? publishedAt;
  final String content;

  News({
    this.author,
    required this.title,
    required this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    required this.content,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    final author = json['author'] as String?;
    final title = json['title'] as String;
    final description = json['description'] as String;
    final url = json['url'] as String?;
    final urlToImage = json['urlToImage'] as String?;
    final publishedAt = DateTime.parse(json['publishedAt'] as String);
    final content = json['content'] as String;

    return News(
      author: author,
      title: title,
      description: description,
      url: url,
      urlToImage: urlToImage,
      publishedAt: publishedAt,
      content: content,
    );
  }
}
