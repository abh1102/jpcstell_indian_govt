class ReportModel {
  final int? id;
  final String title;
  final String fileType;
  final String fileSize;
  final String category;
  final String? fileUrl;
  final String? description;
  final String? publishedDate;

  ReportModel({
    this.id,
    required this.title,
    required this.fileType,
    required this.fileSize,
    required this.category,
    this.fileUrl,
    this.description,
    this.publishedDate,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    // API response has: title, pdf (URL), type (Publication/Report)
    final pdfUrl = (json['pdf'] ?? json['file_url'] ?? '') as String;
    final type = (json['type'] ?? json['category'] ?? '') as String;

    // Derive file type from URL extension or use API type
    String fileType = type;
    if (pdfUrl.isNotEmpty) {
      final lowerUrl = pdfUrl.toLowerCase();
      if (lowerUrl.endsWith('.pdf')) {
        fileType = 'PDF';
      } else if (lowerUrl.endsWith('.xlsx') || lowerUrl.endsWith('.xls')) {
        fileType = 'Excel';
      } else if (lowerUrl.endsWith('.csv')) {
        fileType = 'CSV';
      }
    }

    return ReportModel(
      id: json['id'] as int?,
      title: (json['title'] ?? json['name'] ?? '') as String,
      fileType: fileType,
      fileSize: (json['file_size'] ?? json['size'] ?? '') as String,
      category: type.isNotEmpty ? type : 'All',
      fileUrl: pdfUrl.isNotEmpty ? pdfUrl : null,
      description: json['description'] as String?,
      publishedDate: json['published_date'] as String?,
    );
  }
}
