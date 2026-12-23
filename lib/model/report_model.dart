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
    final pdfUrl = (json['pdf'] ?? json['file_url'] ?? '').toString();
    final type = (json['type'] ?? json['category'] ?? '').toString();
    final path = Uri.tryParse(pdfUrl)?.path.toLowerCase() ?? '';
    String fileType = type;
    if (path.endsWith('.pdf')) {
      fileType = 'PDF';
    } else if (path.endsWith('.xlsx') || path.endsWith('.xls')) {
      fileType = 'Excel';
    } else if (path.endsWith('.csv')) {
      fileType = 'CSV';
    }

    return ReportModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      title: (json['title'] ?? json['name'] ?? '').toString(),
      fileType: fileType,
      fileSize: (json['file_size'] ?? json['size'] ?? '').toString(),
      category: type.isNotEmpty ? type : 'All',
      fileUrl: pdfUrl.isNotEmpty ? pdfUrl : null,
      description: json['description'] as String?,
      publishedDate: json['published_date'] as String?,
    );
  }
}
