class ArticleEntity {
  String author;
  String title;
  String description;
  String url;
  String urlToImage;
  String publishedAt;

  ArticleEntity({
    required this.author,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.title,
  });
}
