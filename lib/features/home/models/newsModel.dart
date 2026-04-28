class Newsmodel {
  final String image;
  final String title;
  final String subtitle;
  final String? content;
  final String? urlcontent;

  Newsmodel({
    required this.image,
    required this.title,
    required this.subtitle,
    this.content, this.urlcontent,
  });

  factory Newsmodel.fromJson(Map<String, dynamic> json) {
    return Newsmodel(
      image: json["urlToImage"] ?? "",
      title: json["title"] ?? "No Title",
      subtitle: json["description"] ?? "No Content",
      content: json["content"] ?? "No Content",
      urlcontent: json["url"] ?? "No url",
    );
  }
}