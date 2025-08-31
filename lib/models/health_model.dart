class HealthSourceModel {
  String? id;  // nullable String to accept null or string values
  String name;

  HealthSourceModel({
    this.id,
    required this.name,
  });

  factory HealthSourceModel.fromJson(Map<String, dynamic> json) {
    return HealthSourceModel(
      id: json['id']?.toString(),  // handles null safely
      name: json['name'] ?? 'Unknown',
    );
  }
}

class HealthArticleModel {
  HealthSourceModel source;
  String? author;        // nullable String
  String title;
  String? description;   // nullable String
  String url;
  String? urlToImage;    // nullable String
  String publishedAt;
  String? content;       // nullable String

  HealthArticleModel({
    required this.source,
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.urlToImage,
    required this.publishedAt,
    this.content,
  });

  factory HealthArticleModel.fromJson(Map<String, dynamic> json) {
    return HealthArticleModel(
      source: HealthSourceModel.fromJson(json['source']),
      author: json['author'],           // can be null
      title: json['title'] ?? 'No Title',
      description: json['description'], // can be null
      url: json['url'] ?? '',
      urlToImage: json['urlToImage'],   // can be null
      publishedAt: json['publishedAt'] ?? '',
      content: json['content'],          // can be null
    );
  }
}

class HealthNewsModel{
  String status;
  int totalResults;
  List<HealthArticleModel> articles;
  HealthNewsModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });
  factory HealthNewsModel.fromJson(Map<String, dynamic> json) {
    List<HealthArticleModel>appleArticleList=[];
    for(Map<String,dynamic>eachAppNews in json['articles']){
      appleArticleList.add(HealthArticleModel.fromJson(eachAppNews));
    }
    return HealthNewsModel(
        status: json['status'],
        totalResults: json['totalResults'],
        articles:appleArticleList
    );
  }
}