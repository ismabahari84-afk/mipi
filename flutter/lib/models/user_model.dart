/// Model data pengguna — sesuai response API Laravel
class UserModel {
  final int id;
  final String nama;
  final String email;
  final String? avatar;
  final String role; // 'free' | 'premium'
  final String? createdAt;

  UserModel({
    required this.id,
    required this.nama,
    required this.email,
    this.avatar,
    this.role = 'free',
    this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      nama: json['nama'] ?? json['name'] ?? '',
      email: json['email'] ?? '',
      avatar: json['avatar'],
      role: json['role'] ?? 'free',
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'nama': nama,
    'email': email,
    'avatar': avatar,
    'role': role,
  };
}
