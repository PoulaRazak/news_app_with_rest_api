class ArticleModel {
  String? author;
  String? title;
  String? description;
  String? urlToImg;
  String? publishedAt;

  ArticleModel(
  {
    this.author,
    this.title,
    this.description,
    this.urlToImg,
    this.publishedAt
});

  factory ArticleModel.fromJson(Map<String,dynamic>json){
    return ArticleModel(
      author: json["author"] ,
      title: json["title"],
      description: json["description"],
      urlToImg: json["urlToImage"]
    );
  }
}

