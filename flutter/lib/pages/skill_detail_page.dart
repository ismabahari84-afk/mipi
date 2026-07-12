import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/speaking_model.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

class SkillDetailPage extends StatefulWidget {
  final SpeakingModel data;
  const SkillDetailPage({super.key, required this.data});

  @override
  State<SkillDetailPage> createState() => _SkillDetailPageState();
}

class _SkillDetailPageState extends State<SkillDetailPage> {
  late VideoPlayerController _controller;
  bool _hasVideoError = false;

  @override
  void initState() {
    super.initState();
    if (widget.data.videoUrl.isNotEmpty) {
      _controller =
          VideoPlayerController.networkUrl(Uri.parse(widget.data.videoUrl))
            ..initialize()
                .then((_) {
                  if (mounted) setState(() {});
                })
                .catchError((_) {
                  if (mounted) setState(() => _hasVideoError = true);
                });
    } else {
      _hasVideoError = true;
      _controller = VideoPlayerController.networkUrl(Uri.parse(''));
    }
  }

  Future<void> _openPdf() async {
    if (widget.data.pdfUrl.isEmpty) {
      _showSnack('PDF tidak tersedia');
      return;
    }
    try {
      final launched = await launchUrl(
        Uri.parse(widget.data.pdfUrl),
        mode: LaunchMode.externalApplication,
      );
      if (!launched) _showSnack('Tidak bisa membuka PDF');
    } catch (e) {
      _showSnack('Error: $e');
    }
  }

  void _showSnack(String msg) {
    if (mounted)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating),
      );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg(context),
      appBar: AppBar(
        backgroundColor: AppColors.surf(context),
        elevation: 0,
        leading: BackButton(color: AppColors.txtPrimary(context)),
        title: Text(
          widget.data.title,
          style: AppTextStyles.heading2.copyWith(
            color: AppColors.txtPrimary(context),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.divider(context)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: _hasVideoError
                  ? Container(
                      height: 200,
                      color: AppColors.cardBlue,
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.video_library_outlined,
                              size: 48,
                              color: AppColors.primary,
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Video belum tersedia',
                              style: AppTextStyles.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    )
                  : _controller.value.isInitialized
                  ? AspectRatio(
                      aspectRatio: _controller.value.aspectRatio,
                      child: VideoPlayer(_controller),
                    )
                  : Container(
                      height: 200,
                      color: AppColors.cardBlue,
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
            ),
            if (!_hasVideoError && _controller.value.isInitialized) ...[
              const SizedBox(height: 16),
              Center(
                child: ElevatedButton.icon(
                  onPressed: () => setState(() {
                    _controller.value.isPlaying
                        ? _controller.pause()
                        : _controller.play();
                  }),
                  icon: Icon(
                    _controller.value.isPlaying
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                  ),
                  label: Text(_controller.value.isPlaying ? 'Pause' : 'Play'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 24),
            Text(
              widget.data.title,
              style: AppTextStyles.heading1.copyWith(
                color: AppColors.txtPrimary(context),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.data.description,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.txtPrimary(context),
                fontSize: 15,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _openPdf,
                icon: const Icon(Icons.download_rounded, size: 20),
                label: const Text(
                  'Download Materi',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
