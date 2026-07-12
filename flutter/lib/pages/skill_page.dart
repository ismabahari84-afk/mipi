import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/speaking_model.dart';
import '../utils/app_config.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import 'skill_detail_page.dart';

/// Halaman list generik untuk semua skill.
/// Aturan akses:
///   - Speaking: semua konten bebas tanpa login
///   - Menu lain: semua konten wajib login + sudah bayar (dihandle dari EnglishScreen)
class SkillPage extends StatefulWidget {
  final String title;
  final String endpoint;
  final IconData icon;
  final Color iconColor;
  final bool isSpeaking; // true = semua konten gratis tanpa login

  const SkillPage({
    super.key,
    required this.title,
    required this.endpoint,
    required this.icon,
    required this.iconColor,
    this.isSpeaking = false,
  });

  @override
  State<SkillPage> createState() => _SkillPageState();
}

class _SkillPageState extends State<SkillPage> {
  List<SpeakingModel> _list = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final url = '${AppConfig.baseUrl}/${widget.endpoint}';
      debugPrint('🔗 Fetching: $url');

      final response = await http
          .get(Uri.parse(url), headers: {'Accept': 'application/json'})
          .timeout(const Duration(seconds: 10));

      debugPrint('📡 Status: ${response.statusCode}');
      debugPrint('📦 Body: ${response.body}');

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final rawList = decoded is List
            ? decoded
            : (decoded is Map && decoded['data'] is List
                  ? decoded['data']
                  : []);
        debugPrint('✅ Items: ${(rawList as List).length}');
        setState(() {
          _list = rawList.map((e) => SpeakingModel.fromJson(e)).toList();
          _isLoading = false;
        });
      } else {
        debugPrint('❌ Error ${response.statusCode}: ${response.body}');
        setState(() {
          _error = 'Server error (${response.statusCode})\n${response.body}';
          _isLoading = false;
        });
      }
    } on Exception catch (e) {
      debugPrint('💥 Exception: $e');
      setState(() {
        _error =
            'Koneksi gagal:\n$e\n\nURL: ${AppConfig.baseUrl}/${widget.endpoint}';
        _isLoading = false;
      });
    }
  }

  /// Speaking: semua item bebas.
  /// Menu lain: sudah pasti login+bayar (gate di EnglishScreen), langsung buka.
  void _handleTap(BuildContext context, int index, SpeakingModel item) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SkillDetailPage(data: item)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg(context),
      appBar: AppBar(
        backgroundColor: AppColors.surf(context),
        elevation: 0,
        leading: BackButton(color: AppColors.txtPrimary(context)),
        title: Text(widget.title, style: AppTextStyles.heading2),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.shadowOf(context)),
        ),
        actions: [
          IconButton(
            onPressed: _fetchData,
            icon: const Icon(Icons.refresh_rounded, color: AppColors.primary),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            )
          : _error != null
          ? _ErrorView(message: _error!, onRetry: _fetchData)
          : _list.isEmpty
          ? _EmptyView(icon: widget.icon, title: widget.title)
          : RefreshIndicator(
              onRefresh: _fetchData,
              color: AppColors.primary,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _list.length,
                itemBuilder: (context, index) {
                  final item = _list[index];
                  return _SkillCard(
                    item: item,
                    icon: widget.icon,
                    iconColor: widget.iconColor,
                    onTap: () => _handleTap(context, index, item),
                  );
                },
              ),
            ),
    );
  }
}

// ─── Sub-widgets ─────────────────────────────────────────────────────────────

class _SkillCard extends StatelessWidget {
  final SpeakingModel item;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _SkillCard({
    required this.item,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surf(context),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowOf(context),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 14),

            // Konten
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: AppTextStyles.sectionTitle.copyWith(
                      color: AppColors.txtPrimary(context),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.description,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.txtSecondary(context),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),

            // Play icon
            Icon(Icons.play_circle_rounded, color: AppColors.primary, size: 28),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              size: 64,
              color: AppColors.textHint,
            ),
            const SizedBox(height: 16),
            // Tampilkan detail error agar mudah debug
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: Text(
                message,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.red,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Coba Lagi'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  final IconData icon;
  final String title;
  const _EmptyView({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: AppColors.textHint),
          const SizedBox(height: 16),
          Text('Belum ada materi $title', style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}
