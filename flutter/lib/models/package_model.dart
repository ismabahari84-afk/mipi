/// Model untuk tabel packages (E-Learning)
class PackageModel {
  final int id;
  final String name;
  final String displayName;
  final String description;
  final double price;
  final bool isFree;
  final String? thumbnail;
  final String? kategori;
  final int sortOrder;
  final String? createdAt;
  final int materialsCount;
  final bool hasQuiz;
  final List<dynamic> materials; // diisi saat getById()

  PackageModel({
    required this.id,
    required this.name,
    required this.displayName,
    required this.description,
    required this.price,
    required this.isFree,
    this.thumbnail,
    this.kategori,
    this.sortOrder = 0,
    this.createdAt,
    this.materialsCount = 0,
    this.hasQuiz = false,
    this.materials = const [],
  });

  factory PackageModel.fromJson(Map<String, dynamic> json) {
    return PackageModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      displayName: json['display_name'] ?? json['name'] ?? '',
      description: json['description'] ?? '',
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      isFree: json['is_free'] == true || json['is_free'] == 1,
      thumbnail: json['thumbnail'],
      kategori: json['kategori'],
      sortOrder: json['sort_order'] ?? 0,
      createdAt: json['created_at'],
      materialsCount: json['materials_count'] ?? 0,
      hasQuiz: json['has_quiz'] == true || json['has_quiz'] == 1,
      materials: json['materials'] is List ? json['materials'] as List : [],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'display_name': displayName,
    'description': description,
    'price': price,
    'is_free': isFree,
    'thumbnail': thumbnail,
    'kategori': kategori,
    'sort_order': sortOrder,
    'created_at': createdAt,
    'materials_count': materialsCount,
    'has_quiz': hasQuiz,
  };

  /// Apakah paket ini gratis (is_free=true atau price=0)
  bool get isGratis => isFree || price == 0;

  /// Harga terformat, mis. "Rp 150.000" atau "Gratis"
  String get formattedPrice {
    if (isGratis) return 'Gratis';
    return 'Rp ${price.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}';
  }
}
