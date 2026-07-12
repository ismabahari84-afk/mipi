/// Model data soal pilihan ganda
class SoalModel {
  final int id;
  final String pertanyaan;
  final String pilihanA;
  final String pilihanB;
  final String pilihanC;
  final String pilihanD;
  final String kunciJawaban; // 'A' | 'B' | 'C' | 'D'
  final String? pembahasan;
  final String mapel;
  final String tingkat; // 'mudah' | 'sedang' | 'sulit'

  SoalModel({
    required this.id,
    required this.pertanyaan,
    required this.pilihanA,
    required this.pilihanB,
    required this.pilihanC,
    required this.pilihanD,
    required this.kunciJawaban,
    this.pembahasan,
    required this.mapel,
    this.tingkat = 'sedang',
  });

  factory SoalModel.fromJson(Map<String, dynamic> json) {
    return SoalModel(
      id: json['id'],
      pertanyaan: json['pertanyaan'] ?? json['question'] ?? '',
      pilihanA: json['pilihan_a'] ?? json['option_a'] ?? '',
      pilihanB: json['pilihan_b'] ?? json['option_b'] ?? '',
      pilihanC: json['pilihan_c'] ?? json['option_c'] ?? '',
      pilihanD: json['pilihan_d'] ?? json['option_d'] ?? '',
      kunciJawaban: json['kunci_jawaban'] ?? json['answer'] ?? 'A',
      pembahasan: json['pembahasan'] ?? json['explanation'],
      mapel: json['mapel'] ?? json['subject'] ?? '',
      tingkat: json['tingkat'] ?? json['level'] ?? 'sedang',
    );
  }

  /// Daftar pilihan sebagai list untuk ditampilkan di UI
  List<String> get pilihan => [
    'A. $pilihanA',
    'B. $pilihanB',
    'C. $pilihanC',
    'D. $pilihanD',
  ];

  /// Jawaban benar dalam format "A. ..."
  String get jawabanLengkap {
    switch (kunciJawaban.toUpperCase()) {
      case 'A':
        return 'A. $pilihanA';
      case 'B':
        return 'B. $pilihanB';
      case 'C':
        return 'C. $pilihanC';
      case 'D':
        return 'D. $pilihanD';
      default:
        return 'A. $pilihanA';
    }
  }
}
