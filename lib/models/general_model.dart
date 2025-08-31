class GeneralSourceModel {
  String? id;  // nullable String to accept null or string values
  String name;

  GeneralSourceModel({
    this.id,
    required this.name,
  });

  factory GeneralSourceModel.fromJson(Map<String, dynamic> json) {
    return GeneralSourceModel(
      id: json['id']?.toString(),  // handles null safely
      name: json['name'] ?? 'Unknown',
    );
  }
}

class GeneralArticleModel {
  GeneralSourceModel source;
  String? author;        // nullable String
  String title;
  String? description;   // nullable String
  String url;
  String? urlToImage;    // nullable String
  String publishedAt;
  String? content;       // nullable String

  GeneralArticleModel({
    required this.source,
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.urlToImage,
    required this.publishedAt,
    this.content,
  });

  factory GeneralArticleModel.fromJson(Map<String, dynamic> json) {
    return GeneralArticleModel(
      source: GeneralSourceModel.fromJson(json['source']),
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

class GeneralNewsModel{
  String status;
  int totalResults;
  List<GeneralArticleModel> articles;
  GeneralNewsModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });
  factory GeneralNewsModel.fromJson(Map<String, dynamic> json) {
    List<GeneralArticleModel>appleArticleList=[];
    for(Map<String,dynamic>eachAppNews in json['articles']){
      appleArticleList.add(GeneralArticleModel.fromJson(eachAppNews));
    }
    return GeneralNewsModel(
        status: json['status'],
        totalResults: json['totalResults'],
        articles:appleArticleList
    );
  }
}