class TeslaSourceModel{
  String?id;
  String name;
  TeslaSourceModel({
    this.id,
    required this.name,
  });
  factory TeslaSourceModel.fromJson(Map<String, dynamic> json) {
    return TeslaSourceModel(
      id: json['id']?.toString(),  // handles null safely
      name: json['name'] ?? 'Unknown',
    );
  }
}
class TeslaArticleModel{
  String? author;        // nullable String
String title;
String? description;   // nullable String
String url;
String? urlToImage;    // nullable String
String publishedAt;
String? content;
TeslaSourceModel source;
  TeslaArticleModel({
    required this.source,
    required this.author,
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
  });
  factory TeslaArticleModel.fromJson(Map<String, dynamic> json) {
    return TeslaArticleModel(
      source: TeslaSourceModel.fromJson(json['source']),
      author: json['author'],           // can be null
      title: json['title'] ?? 'No Title',
      description: json['description'], // can be null
      url: json['url'] ?? '',
      urlToImage: json['urlToImage'],   // can be null
      publishedAt: json['publishedAt'] ?? '',
      content: json['content'],
    );
  }
}
class TeslaNewsModel{
  String status;
  int totalResults;
  List<TeslaArticleModel> articles;
  TeslaNewsModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });
  factory TeslaNewsModel.fromJson(Map<String, dynamic> json) {
    return TeslaNewsModel(
      status: json['status'],
      totalResults: json['totalResults'],
      articles: List<TeslaArticleModel>.from(json['articles'].map((e) =>TeslaArticleModel.fromJson(e))),
    );
  }
}