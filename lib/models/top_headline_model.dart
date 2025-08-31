class HeadlineSourceModel {
  String? id;  // nullable String to accept null or string values
  String name;

  HeadlineSourceModel({
    this.id,
    required this.name,
  });

  factory HeadlineSourceModel.fromJson(Map<String, dynamic> json) {
    return HeadlineSourceModel(
      id: json['id']?.toString(),  // handles null safely
      name: json['name'] ?? 'Unknown',
    );
  }
}

class HeadlineArticleModel {
  HeadlineSourceModel source;
  String? author;        // nullable String
  String title;
  String? description;   // nullable String
  String url;
  String? urlToImage;    // nullable String
  String publishedAt;
  String? content;       // nullable String

  HeadlineArticleModel({
    required this.source,
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.urlToImage,
    required this.publishedAt,
    this.content,
  });

  factory HeadlineArticleModel.fromJson(Map<String, dynamic> json) {
    return HeadlineArticleModel(
      source: HeadlineSourceModel.fromJson(json['source']),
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

class HeadlineNewsModel{
  String status;
  int totalResults;
  List<HeadlineArticleModel> articles;
  HeadlineNewsModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });
  factory HeadlineNewsModel.fromJson(Map<String, dynamic> json) {
    List<HeadlineArticleModel>appleArticleList=[];
    for(Map<String,dynamic>eachAppNews in json['articles']){
      appleArticleList.add(HeadlineArticleModel.fromJson(eachAppNews));
    }
    return HeadlineNewsModel(
        status: json['status'],
        totalResults: json['totalResults'],
        articles:appleArticleList
    );
  }
}