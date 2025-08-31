class ScienceSourceModel {
  String? id;  // nullable String to accept null or string values
  String name;

  ScienceSourceModel({
    this.id,
    required this.name,
  });

  factory ScienceSourceModel.fromJson(Map<String, dynamic> json) {
    return ScienceSourceModel(
      id: json['id']?.toString(),  // handles null safely
      name: json['name'] ?? 'Unknown',
    );
  }
}

class ScienceArticleModel {
  ScienceSourceModel source;
  String? author;        // nullable String
  String title;
  String? description;   // nullable String
  String url;
  String? urlToImage;    // nullable String
  String publishedAt;
  String? content;       // nullable String

  ScienceArticleModel({
    required this.source,
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.urlToImage,
    required this.publishedAt,
    this.content,
  });

  factory ScienceArticleModel.fromJson(Map<String, dynamic> json) {
    return ScienceArticleModel(
      source:ScienceSourceModel.fromJson(json['source']),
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

class ScienceNewsModel{
  String status;
  int totalResults;
  List<ScienceArticleModel> articles;
  ScienceNewsModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });
  factory ScienceNewsModel.fromJson(Map<String, dynamic> json) {
    List<ScienceArticleModel>appleArticleList=[];
    for(Map<String,dynamic>eachAppNews in json['articles']){
      appleArticleList.add(ScienceArticleModel.fromJson(eachAppNews));
    }
    return ScienceNewsModel(
        status: json['status'],
        totalResults: json['totalResults'],
        articles:appleArticleList
    );
  }
}