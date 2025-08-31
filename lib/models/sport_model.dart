class SportSourceModel{
  String?id;
  String name;
  SportSourceModel({
    this.id,
    required this.name,
  });
  factory SportSourceModel.fromJson(Map<String, dynamic> json) {
    return SportSourceModel(
      id: json['id']?.toString(),  // handles null safely
      name: json['name'] ?? 'Unknown',
    );
  }
}
class SportArticleModel{
  String? author;        // nullable String
  String title;
  String? description;   // nullable String
  String url;
  String? urlToImage;    // nullable String
  String publishedAt;
  String? content;
  SportSourceModel source;
  SportArticleModel({
    required this.source,
    required this.author,
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
  });
  factory SportArticleModel.fromJson(Map<String, dynamic> json) {
    return SportArticleModel(
      source: SportSourceModel.fromJson(json['source']),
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
class SportNewsModel{
  String status;
  int totalResults;
  List<SportArticleModel> articles;
  SportNewsModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });
  factory SportNewsModel.fromJson(Map<String, dynamic> json) {
    return SportNewsModel(
      status: json['status'],
      totalResults: json['totalResults'],
      articles: List<SportArticleModel>.from(json['articles'].map((e) =>SportArticleModel.fromJson(e))),
    );
  }
}