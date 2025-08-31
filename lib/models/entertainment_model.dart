class EntertainmentSourceModel {
  String? id;  // nullable String to accept null or string values
  String name;

  EntertainmentSourceModel({
    this.id,
    required this.name,
  });

  factory EntertainmentSourceModel.fromJson(Map<String, dynamic> json) {
    return EntertainmentSourceModel(
      id: json['id']?.toString(),  // handles null safely
      name: json['name'] ?? 'Unknown',
    );
  }
}

class EntertainmentArticleModel {
  EntertainmentSourceModel source;
  String? author;        // nullable String
  String title;
  String? description;   // nullable String
  String url;
  String? urlToImage;    // nullable String
  String publishedAt;
  String? content;       // nullable String

  EntertainmentArticleModel({
    required this.source,
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.urlToImage,
    required this.publishedAt,
    this.content,
  });

  factory EntertainmentArticleModel.fromJson(Map<String, dynamic> json) {
    return EntertainmentArticleModel(
      source: EntertainmentSourceModel.fromJson(json['source']),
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

class EntertainmentNewsModel{
  String status;
  int totalResults;
  List<EntertainmentArticleModel> articles;
  EntertainmentNewsModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });
  factory EntertainmentNewsModel.fromJson(Map<String, dynamic> json) {
    List<EntertainmentArticleModel>appleArticleList=[];
    for(Map<String,dynamic>eachAppNews in json['articles']){
      appleArticleList.add(EntertainmentArticleModel.fromJson(eachAppNews));
    }
    return EntertainmentNewsModel(
        status: json['status'],
        totalResults: json['totalResults'],
        articles:appleArticleList
    );
  }
}