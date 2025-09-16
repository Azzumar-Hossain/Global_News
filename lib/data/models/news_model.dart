class NewsArticle {
  final String title;
  final String description;
  final String content;
  final String url;
  final String image;
  final String sourceName;

  NewsArticle({
    required this.title,
    required this.description,
    required this.content,
    required this.url,
    required this.image,
    required this.sourceName,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      content: json["content"] ?? "",
      url: json["url"] ?? "",
      image: json["image"] ?? "",
      sourceName: json["source"]["name"] ?? "",
    );
  }
}
