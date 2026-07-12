// lib/models/speaking_model.dart

class SpeakingModel {
  final int id;
  final String title;
  final String description;
  final String videoUrl;
  final String pdfUrl;

  SpeakingModel({
    required this.id,
    required this.title,
    required this.description,
    required this.videoUrl,
    required this.pdfUrl,
  });

  factory SpeakingModel.fromJson(Map<String, dynamic> json) {
    return SpeakingModel(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      // video_url sudah berisi URL lengkap dari Laravel (lihat response JSON modul)
      videoUrl: json['video_url'] ?? json['video'] ?? '',
      pdfUrl: json['pdf_url'] ?? json['pdf'] ?? '',
    );
  }
}
