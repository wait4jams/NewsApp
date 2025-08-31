class BusinessSourceModel {
  String? id;  // nullable String to accept null or string values
  String name;

  BusinessSourceModel({
    this.id,
    required this.name,
  });

  factory BusinessSourceModel.fromJson(Map<String, dynamic> json) {
    return BusinessSourceModel(
      id: json['id']?.toString(),  // handles null safely
      name: json['name'] ?? 'Unknown',
    );
  }
}

class BusinessArticleModel {
  BusinessSourceModel source;
  String? author;        // nullable String
  String title;
  String? description;   // nullable String
  String url;
  String? urlToImage;    // nullable String
  String publishedAt;
  String? content;       // nullable String

  BusinessArticleModel({
    required this.source,
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.urlToImage,
    required this.publishedAt,
    this.content,
  });

  factory BusinessArticleModel.fromJson(Map<String, dynamic> json) {
    return BusinessArticleModel(
      source: BusinessSourceModel.fromJson(json['source']),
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

class BusinessNewsModel{
  String status;
  int totalResults;
  List<BusinessArticleModel> articles;
  BusinessNewsModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });
  factory BusinessNewsModel.fromJson(Map<String, dynamic> json) {
    List<BusinessArticleModel>appleArticleList=[];
    for(Map<String,dynamic>eachAppNews in json['articles']){
      appleArticleList.add(BusinessArticleModel.fromJson(eachAppNews));
    }
    return BusinessNewsModel(
        status: json['status'],
        totalResults: json['totalResults'],
        articles:appleArticleList
    );
  }
}