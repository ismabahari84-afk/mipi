/// Model data tryout/ujian
class TryoutModel {
  final int id;
  final String nama;
  final String kategori; // 'UTBK' | 'PAS' | 'Ujian Mandiri'
  final int jumlahSoal;
  final int durasiMenit;
  final bool isFree;
  final double rating;
  final int jumlahPeserta;
  final String? tanggalMulai;
  final String? tanggalSelesai;
  final bool isActive;

  TryoutModel({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.jumlahSoal,
    required this.durasiMenit,
    this.isFree = false,
    this.rating = 0.0,
    this.jumlahPeserta = 0,
    this.tanggalMulai,
    this.tanggalSelesai,
    this.isActive = true,
  });

  factory TryoutModel.fromJson(Map<String, dynamic> json) {
    return TryoutModel(
      id: json['id'],
      nama: json['nama'] ?? json['name'] ?? '',
      kategori: json['kategori'] ?? json['category'] ?? '',
      jumlahSoal: json['jumlah_soal'] ?? json['total_questions'] ?? 0,
      durasiMenit: json['durasi_menit'] ?? json['duration'] ?? 60,
      isFree: json['is_free'] ?? false,
      rating: (json['rating'] ?? 0).toDouble(),
      jumlahPeserta: json['jumlah_peserta'] ?? json['participants'] ?? 0,
      tanggalMulai: json['tanggal_mulai'] ?? json['start_date'],
      tanggalSelesai: json['tanggal_selesai'] ?? json['end_date'],
      isActive: json['is_active'] ?? true,
    );
  }
}
