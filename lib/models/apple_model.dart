class AppleSourceModel {
  String? id;  // nullable String to accept null or string values
  String name;

  AppleSourceModel({
    this.id,
    required this.name,
  });

  factory AppleSourceModel.fromJson(Map<String, dynamic> json) {
    return AppleSourceModel(
      id: json['id']?.toString(),  // handles null safely
      name: json['name'] ?? 'Unknown',
    );
  }
}

class AppleArticleModel {
  AppleSourceModel source;
  String? author;        // nullable String
  String title;
  String? description;   // nullable String
  String url;
  String? urlToImage;    // nullable String
  String publishedAt;
  String? content;       // nullable String

  AppleArticleModel({
    required this.source,
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.urlToImage,
    required this.publishedAt,
    this.content,
  });

  factory AppleArticleModel.fromJson(Map<String, dynamic> json) {
    return AppleArticleModel(
      source: AppleSourceModel.fromJson(json['source']),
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

class AppleNewsModel{
  String status;
  int totalResults;
  List<AppleArticleModel> articles;
  AppleNewsModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });
  factory AppleNewsModel.fromJson(Map<String, dynamic> json) {
    List<AppleArticleModel>appleArticleList=[];
    for(Map<String,dynamic>eachAppNews in json['articles']){
      appleArticleList.add(AppleArticleModel.fromJson(eachAppNews));
    }
    return AppleNewsModel(
      status: json['status'],
      totalResults: json['totalResults'],
      articles:appleArticleList
    );
  }
}