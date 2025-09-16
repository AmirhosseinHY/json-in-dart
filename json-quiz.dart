class StatusData {
  final String status;
  final int totalResults;
  final List<ArticleData> articles;

  StatusData(this.status, this.totalResults, this.articles);

  StatusData.fromJson(Map<String, dynamic> json)
    : status = json['status'],
      totalResults = json['totalResults'],
      articles = (json['articles'] as List)
          .map((item) => ArticleData.fromJson(item))
          .toList();
}

class ArticleData {
  final SourceData source;
  final String author;
  final String title;
  final String description;
  final String url;
  final String urlToImage;
  final String publishedAt;
  final String content;

  ArticleData(
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  );

  ArticleData.fromJson(Map<String, dynamic> json)
    : source = SourceData.fromJson(json['source']),
      author = json['author'],
      title = json['title'],
      description = json['description'],
      url = json['url'],
      urlToImage = json['urlToImage'],
      publishedAt = json['publishedAt'],
      content = json['content'];
}

class SourceData {
  final String? id;
  final String name;

  SourceData(this.id, this.name);

  SourceData.fromJson(Map<String, dynamic> json)
    : id = json['id'],
      name = json['name'];
}
