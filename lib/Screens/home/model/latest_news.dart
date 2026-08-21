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
      id: json['id'] as int? ?? 0,
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
    );
  }
}
