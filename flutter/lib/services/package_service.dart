// lib/services/package_service.dart
import '../models/material_model.dart';
import '../models/package_model.dart';
import 'api_service.dart';

class PackageService {
  PackageService._();

  /// GET /packages — ambil semua packages
  static Future<List<PackageModel>> getAll() async {
    final data = await ApiService.get('/packages');
    final list = data is List
        ? data
        : (data is Map && data['data'] is List ? data['data'] : []);
    return (list as List)
        .map((e) => PackageModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// GET /packages/{id} — ambil detail + materials
  static Future<PackageModel> getById(int id) async {
    final data = await ApiService.get('/packages/$id');
    final json = data is Map && data['data'] is Map ? data['data'] : data;
    return PackageModel.fromJson(json as Map<String, dynamic>);
  }

  /// Mengambil daftar MaterialModel dari PackageModel yang sudah di-load getById()
  static List<MaterialModel> parseMaterials(PackageModel pkg) {
    return pkg.materials
        .map((e) => MaterialModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
