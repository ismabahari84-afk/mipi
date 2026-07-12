/// Model data materi pelajaran
class MateriModel {
  final int id;
  final String judul;
  final String mapel;
  final String deskripsi;
  final String? videoUrl;
  final String? pdfUrl;
  final String? thumbnail;
  final int urutan;
  final String createdAt;

  MateriModel({
    required this.id,
    required this.judul,
    required this.mapel,
    required this.deskripsi,
    this.videoUrl,
    this.pdfUrl,
    this.thumbnail,
    this.urutan = 0,
    this.createdAt = '',
  });

  factory MateriModel.fromJson(Map<String, dynamic> json) {
    return MateriModel(
      id: json['id'],
      judul: json['judul'] ?? json['title'] ?? '',
      mapel: json['mapel'] ?? json['subject'] ?? '',
      deskripsi: json['deskripsi'] ?? json['description'] ?? '',
      videoUrl: json['video_url'],
      pdfUrl: json['pdf_url'],
      thumbnail: json['thumbnail'],
      urutan: json['urutan'] ?? json['order'] ?? 0,
      createdAt: json['created_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'judul': judul,
    'mapel': mapel,
    'deskripsi': deskripsi,
    'video_url': videoUrl,
    'pdf_url': pdfUrl,
    'thumbnail': thumbnail,
    'urutan': urutan,
  };
}
