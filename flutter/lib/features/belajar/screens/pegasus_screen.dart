import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class PegasusScreen extends StatefulWidget {
  const PegasusScreen({super.key});

  @override
  State<PegasusScreen> createState() => _PegasusScreenState();
}

class _PegasusScreenState extends State<PegasusScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;

  final List<Map<String, String>> _messages = [
    {
      'role': 'ai',
      'text':
          'Halo! Saya Pegasus, asisten belajar AI kamu. Tanyakan apa saja tentang pelajaran!',
    },
  ];

  String _generateAiReply(String userMessage) {
    final lower = userMessage.toLowerCase();
    if (lower.contains('fisika')) {
      return 'Fisika adalah ilmu yang mempelajari materi, energi, dan interaksinya. Topik apa yang ingin kamu pelajari? Misalnya: mekanika, termodinamika, gelombang, atau listrik?';
    } else if (lower.contains('kimia')) {
      return 'Kimia mempelajari komposisi, struktur, sifat, dan perubahan materi. Apakah kamu ingin belajar tentang ikatan kimia, reaksi kimia, atau stoikiometri?';
    } else if (lower.contains('biologi')) {
      return 'Biologi adalah ilmu kehidupan yang mencakup sel, genetika, ekologi, dan evolusi. Topik biologi apa yang sedang kamu pelajari?';
    } else if (lower.contains('matematika') || lower.contains('math')) {
      return 'Matematika mencakup banyak topik seperti aljabar, kalkulus, statistika, dan geometri. Bagian mana yang ingin kamu kuasai?';
    } else if (lower.contains('sejarah')) {
      return 'Sejarah Indonesia sangat kaya! Dari kerajaan-kerajaan Nusantara, masa kolonial, hingga kemerdekaan. Periode mana yang ingin kamu pelajari?';
    } else if (lower.contains('bahasa inggris') || lower.contains('english')) {
      return 'Untuk meningkatkan bahasa Inggris, kamu bisa fokus pada grammar, vocabulary, reading comprehension, atau writing. Mana yang ingin kamu tingkatkan?';
    } else if (lower.contains('bahasa indonesia')) {
      return 'Bahasa Indonesia mencakup tata bahasa, sastra, dan keterampilan berbahasa. Apakah kamu butuh bantuan dengan teks, puisi, atau tata bahasa?';
    } else if (lower.contains('halo') ||
        lower.contains('hai') ||
        lower.contains('hello')) {
      return 'Halo! Senang bertemu kamu 😊 Saya siap membantu belajar. Mata pelajaran apa yang ingin kamu diskusikan hari ini?';
    } else if (lower.contains('terima kasih') || lower.contains('makasih')) {
      return 'Sama-sama! Jangan ragu untuk bertanya lagi ya. Saya selalu siap membantu belajarmu 🎓';
    } else {
      return 'Pertanyaan bagus! Mari kita bahas lebih dalam... Bisa kamu jelaskan lebih spesifik topik yang ingin kamu pelajari? Saya akan membantu dengan penjelasan yang mudah dipahami.';
    }
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add({'role': 'user', 'text': text});
      _isTyping = true;
    });
    _controller.clear();
    _scrollToBottom();
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (!mounted) return;
      setState(() {
        _messages.add({'role': 'ai', 'text': _generateAiReply(text)});
        _isTyping = false;
      });
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: const BackButton(color: AppColors.textPrimary),
        title: Row(
          children: [
            const Text('Pegasus AI', style: AppTextStyles.heading2),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('AI', style: AppTextStyles.badge),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.shadow),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (_isTyping && index == _messages.length) {
                  return const _TypingIndicator();
                }
                final msg = _messages[index];
                return _ChatBubble(
                  text: msg['text']!,
                  isAi: msg['role'] == 'ai',
                );
              },
            ),
          ),
          _InputBar(controller: _controller, onSend: _sendMessage),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final String text;
  final bool isAi;
  const _ChatBubble({required this.text, required this.isAi});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isAi ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isAi ? AppColors.cardBlue : AppColors.primary,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isAi ? 4 : 16),
            bottomRight: Radius.circular(isAi ? 16 : 4),
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          text,
          style: AppTextStyles.bodyMedium.copyWith(
            color: isAi ? AppColors.textPrimary : Colors.white,
            height: 1.5,
          ),
        ),
      ),
    );
  }
}

class _TypingIndicator extends StatelessWidget {
  const _TypingIndicator();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: const BoxDecoration(
          color: AppColors.cardBlue,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16),
            bottomLeft: Radius.circular(4),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _Dot(delay: 0),
            const SizedBox(width: 4),
            _Dot(delay: 200),
            const SizedBox(width: 4),
            _Dot(delay: 400),
          ],
        ),
      ),
    );
  }
}

class _Dot extends StatefulWidget {
  final int delay;
  const _Dot({required this.delay});

  @override
  State<_Dot> createState() => _DotState();
}

class _DotState extends State<_Dot> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _anim = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _ctrl.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _anim,
      child: Container(
        width: 8,
        height: 8,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  const _InputBar({required this.controller, required this.onSend});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => onSend(),
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: 'Tanyakan sesuatu...',
                hintStyle: AppTextStyles.bodyMedium,
                filled: true,
                fillColor: AppColors.background,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onSend,
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
