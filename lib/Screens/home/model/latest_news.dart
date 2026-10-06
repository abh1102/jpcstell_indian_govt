// ============================================================
// NEWS MODEL
// ============================================================

class LatestNews {
  final int id;
  final String title;
  final String description;
  final String date;
  final String image;
  final String url;

  LatestNews({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.image,
    this.url = '',
  });

  factory LatestNews.fromJson(Map<String, dynamic> json) {
    return LatestNews(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id']?.toString() ?? '') ?? 0,

      title: json['title']?.toString() ?? '',

      description: json['description']?.toString() ?? '',

      // API field is published_date
      date: json['published_date']?.toString() ?? '',

      image: json['image']?.toString() ?? '',

      url: json['url']?.toString() ?? '',
    );
  }
}