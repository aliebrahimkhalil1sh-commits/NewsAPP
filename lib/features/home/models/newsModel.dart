class Newsmodel {
  final String image;
  final String title;
  final String subtitle;
  final String? content;

  Newsmodel({
    required this.image,
    required this.title,
    required this.subtitle,
    this.content,
  });

  factory Newsmodel.fromJson(Map<String, dynamic> json) {
    return Newsmodel(
      image: json["urlToImage"] ?? "",
      title: json["title"] ?? "No Title",
      subtitle: json["description"] ?? "No Content",
      content: json["content"] ?? "No Content",
    );
  }
}