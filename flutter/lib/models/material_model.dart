/// Model untuk Learning Materials (dari GET /packages/{id})
class MaterialModel {
  final int id;
  final String title;
  final String description;
  final String kategori;
  final String video;
  final String? pdf;

  MaterialModel({
    required this.id,
    required this.title,
    required this.description,
    required this.kategori,
    required this.video,
    this.pdf,
  });

  factory MaterialModel.fromJson(Map<String, dynamic> json) {
    return MaterialModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      kategori: json['kategori'] ?? '',
      video: json['video'] ?? '',
      pdf: json['pdf'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'kategori': kategori,
    'video': video,
    'pdf': pdf,
  };

  bool get hasVideo => video.trim().isNotEmpty;
  bool get hasPdf => pdf != null && pdf!.trim().isNotEmpty;
}
