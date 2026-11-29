class ImageModel {
  int id;
  String url;
  String title;
  String thumbnailUrl;

  ImageModel({
    required this.id,
    required this.url,
    required this.title,
    required this.thumbnailUrl,
  });

  ImageModel.fromJson(Map<String, dynamic> json)
    : id = json['id'],
      url = json['url'],
      title = json['title'],
      thumbnailUrl = json['thumbnailUrl'];

  Map<String, dynamic> toJson() => {
    'id': id,
    'url': url,
    'title': title,
    'thumbnailUrl': thumbnailUrl,
  };
}
