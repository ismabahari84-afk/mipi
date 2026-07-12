// lib/pages/word_of_the_day_screen.dart
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

// ── Data model ────────────────────────────────────────────────────────────────

class _WordEntry {
  final String word;
  final String phonetic;
  final String partOfSpeech;
  final String definition;
  final String translation; // Indonesian
  final String example;
  final String exampleTranslation;
  final List<String> synonyms;
  final List<String> antonyms;
  final String tip; // memory tip
  final Color color;
  final Color bgColor;
  final String emoji;
  final int xp;

  const _WordEntry({
    required this.word,
    required this.phonetic,
    required this.partOfSpeech,
    required this.definition,
    required this.translation,
    required this.example,
    required this.exampleTranslation,
    required this.synonyms,
    required this.antonyms,
    required this.tip,
    required this.color,
    required this.bgColor,
    required this.emoji,
    required this.xp,
  });
}

// ── 7 kata (satu per hari dalam seminggu) ─────────────────────────────────────

const _wordBank = [
  _WordEntry(
    word: 'Perseverance',
    phonetic: '/pəˌsɪvɪərəns/',
    partOfSpeech: 'noun',
    definition:
        'Continued effort and determination to do or achieve something despite difficulty, failure, or opposition.',
    translation: 'Ketekunan; ketabahan dalam menghadapi rintangan',
    example:
        'Her perseverance in studying English every day finally paid off when she passed the IELTS exam.',
    exampleTranslation:
        'Ketekunannya belajar bahasa Inggris setiap hari akhirnya membuahkan hasil ketika ia lulus ujian IELTS.',
    synonyms: ['tenacity', 'persistence', 'resilience', 'determination'],
    antonyms: ['giving up', 'surrender', 'apathy'],
    tip:
        '💡 Think of "per" (through) + "severe" (strict) — staying strict with yourself through tough times.',
    color: Color(0xFF4F7CFF),
    bgColor: Color(0xFFEEF2FF),
    emoji: '💪',
    xp: 10,
  ),
  _WordEntry(
    word: 'Eloquent',
    phonetic: '/ˈɛləkwənt/',
    partOfSpeech: 'adjective',
    definition:
        'Fluent or persuasive in speaking or writing; clearly expressing or indicating something.',
    translation: 'Fasih; pandai berbicara dengan jelas dan meyakinkan',
    example:
        'The president gave an eloquent speech that moved the entire audience to tears.',
    exampleTranslation:
        'Presiden itu memberikan pidato yang fasih yang menggerakkan seluruh penonton hingga menangis.',
    synonyms: ['articulate', 'fluent', 'persuasive', 'expressive'],
    antonyms: ['inarticulate', 'hesitant', 'tongue-tied'],
    tip:
        '💡 "Eloquent" sounds like "e-lock-went" — imagine your words unlocking hearts.',
    color: Color(0xFF7C4DFF),
    bgColor: Color(0xFFEDE0FF),
    emoji: '🗣️',
    xp: 12,
  ),
  _WordEntry(
    word: 'Ambiguous',
    phonetic: '/æmˈbɪɡjuəs/',
    partOfSpeech: 'adjective',
    definition:
        'Open to more than one interpretation; not having one obvious meaning; unclear or inexact.',
    translation:
        'Ambigu; memiliki lebih dari satu arti; tidak jelas atau membingungkan',
    example:
        'The instructions were so ambiguous that students interpreted them in completely different ways.',
    exampleTranslation:
        'Petunjuknya sangat ambigu sehingga para siswa menafsirkannya dengan cara yang sangat berbeda.',
    synonyms: ['unclear', 'vague', 'equivocal', 'obscure'],
    antonyms: ['clear', 'explicit', 'definite', 'unambiguous'],
    tip:
        '💡 "Ambi-" means "both sides" in Latin — like ambidextrous. Ambiguous = can go both ways!',
    color: Color(0xFFE65100),
    bgColor: Color(0xFFFFEDD5),
    emoji: '🤔',
    xp: 15,
  ),
  _WordEntry(
    word: 'Empathy',
    phonetic: '/ˈɛmpəθi/',
    partOfSpeech: 'noun',
    definition:
        'The ability to understand and share the feelings of another person; putting yourself in someone else\'s shoes.',
    translation:
        'Empati; kemampuan memahami dan merasakan apa yang dirasakan orang lain',
    example:
        'Good teachers show empathy toward struggling students by offering extra support and encouragement.',
    exampleTranslation:
        'Guru yang baik menunjukkan empati kepada siswa yang kesulitan dengan memberikan dukungan dan semangat ekstra.',
    synonyms: ['compassion', 'understanding', 'sympathy', 'sensitivity'],
    antonyms: ['indifference', 'apathy', 'coldness'],
    tip:
        '💡 "Em-" = inside, "pathos" = feeling. Empathy = feeling from inside someone else\'s perspective.',
    color: Color(0xFFE91E8C),
    bgColor: Color(0xFFFFE0EC),
    emoji: '🤝',
    xp: 10,
  ),
  _WordEntry(
    word: 'Pragmatic',
    phonetic: '/præɡˈmætɪk/',
    partOfSpeech: 'adjective',
    definition:
        'Dealing with things sensibly and realistically in a way that is based on practical rather than theoretical considerations.',
    translation:
        'Pragmatis; bersifat praktis; lebih mengutamakan solusi nyata daripada teori',
    example:
        'Instead of debating grammar rules endlessly, a pragmatic learner focuses on real conversations.',
    exampleTranslation:
        'Daripada berdebat tentang aturan tata bahasa tanpa henti, pelajar yang pragmatis fokus pada percakapan nyata.',
    synonyms: ['practical', 'realistic', 'sensible', 'rational'],
    antonyms: ['idealistic', 'impractical', 'theoretical'],
    tip:
        '💡 Pragmatic people ask "Does it work?" not "Is it perfect?" — a great mindset for language learning!',
    color: Color(0xFF00897B),
    bgColor: Color(0xFFD4F5EC),
    emoji: '🎯',
    xp: 12,
  ),
  _WordEntry(
    word: 'Verbose',
    phonetic: '/vɜːrˈboʊs/',
    partOfSpeech: 'adjective',
    definition:
        'Using more words than needed; expressing ideas in a long and often unclear way.',
    translation:
        'Bertele-tele; menggunakan terlalu banyak kata yang tidak perlu dalam berbicara atau menulis',
    example:
        'His verbose emails took so long to read that colleagues started ignoring them.',
    exampleTranslation:
        'Email-emailnya yang bertele-tele membutuhkan waktu lama untuk dibaca sehingga rekan-rekannya mulai mengabaikannya.',
    synonyms: ['wordy', 'long-winded', 'prolix', 'rambling'],
    antonyms: ['concise', 'succinct', 'brief', 'terse'],
    tip:
        '💡 "Verb-" relates to words. Verbose = too "verby" — overloaded with words!',
    color: Color(0xFF1565C0),
    bgColor: Color(0xFFDCEEFF),
    emoji: '📝',
    xp: 15,
  ),
  _WordEntry(
    word: 'Resilient',
    phonetic: '/rɪˈzɪliənt/',
    partOfSpeech: 'adjective',
    definition:
        'Able to recover quickly from difficult conditions; having the capacity to spring back into shape after adversity.',
    translation:
        'Tangguh; mampu pulih dengan cepat dari kondisi sulit; tidak mudah menyerah',
    example:
        'Resilient language learners don\'t quit after making mistakes — they treat errors as lessons.',
    exampleTranslation:
        'Pelajar bahasa yang tangguh tidak menyerah setelah membuat kesalahan — mereka memperlakukan kesalahan sebagai pelajaran.',
    synonyms: ['tough', 'adaptable', 'flexible', 'strong'],
    antonyms: ['fragile', 'weak', 'vulnerable'],
    tip:
        '💡 Think of a rubber band — it stretches but always bounces back. That\'s resilience!',
    color: Color(0xFFC62828),
    bgColor: Color(0xFFFFE0EC),
    emoji: '🌱',
    xp: 10,
  ),
];

// ── Screen utama ──────────────────────────────────────────────────────────────

class WordOfTheDayScreen extends StatefulWidget {
  const WordOfTheDayScreen({super.key});

  @override
  State<WordOfTheDayScreen> createState() => _WordOfTheDayScreenState();
}

class _WordOfTheDayScreenState extends State<WordOfTheDayScreen>
    with SingleTickerProviderStateMixin {
  late final _WordEntry _today;
  bool _xpClaimed = false;
  late AnimationController _bounceCtrl;
  late Animation<double> _bounceAnim;

  @override
  void initState() {
    super.initState();
    // Pilih kata berdasarkan hari dalam minggu (0–6)
    final dayIndex = DateTime.now().weekday - 1; // weekday: 1=Mon … 7=Sun
    _today = _wordBank[dayIndex % _wordBank.length];

    _bounceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _bounceAnim = CurvedAnimation(
      parent: _bounceCtrl,
      curve: Curves.elasticOut,
    );
  }

  @override
  void dispose() {
    _bounceCtrl.dispose();
    super.dispose();
  }

  void _claimXp() {
    if (_xpClaimed) return;
    setState(() => _xpClaimed = true);
    _bounceCtrl.forward(from: 0);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '🎉 +${_today.xp} XP earned! Keep learning!',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: const Color(0xFF00897B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg(context),
      body: CustomScrollView(
        slivers: [
          // ── Header ────────────────────────────────────────
          SliverToBoxAdapter(child: _buildHeader(context)),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Word card ────────────────────────────
                  _WordCard(entry: _today),
                  const SizedBox(height: 20),

                  // ── Definition ───────────────────────────
                  _SectionCard(
                    title: '📖 Definition',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _today.definition,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.txtPrimary(context),
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF8E1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(
                                0xFFFFD166,
                              ).withValues(alpha: 0.5),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                '🇮🇩',
                                style: TextStyle(fontSize: 16),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _today.translation,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppColors.txtPrimary(context),
                                    height: 1.5,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Example sentence ─────────────────────
                  _SectionCard(
                    title: '💬 Example Sentence',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _HighlightedExample(
                          sentence: _today.example,
                          word: _today.word,
                          color: _today.color,
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0F4FF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                '🇮🇩',
                                style: TextStyle(fontSize: 16),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _today.exampleTranslation,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.txtSecondary(context),
                                    height: 1.5,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Synonyms & Antonyms ───────────────────
                  Row(
                    children: [
                      Expanded(
                        child: _SectionCard(
                          title: '✅ Synonyms',
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: _today.synonyms
                                .map(
                                  (s) => _WordChip(
                                    label: s,
                                    color: const Color(0xFF00897B),
                                    bgColor: const Color(0xFFD4F5EC),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _SectionCard(
                          title: '❌ Antonyms',
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: _today.antonyms
                                .map(
                                  (s) => _WordChip(
                                    label: s,
                                    color: const Color(0xFFC62828),
                                    bgColor: const Color(0xFFFFE0EC),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // ── Memory Tip ────────────────────────────
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          _today.color.withValues(alpha: 0.1),
                          _today.bgColor,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _today.color.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '🧠 Memory Tip',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: _today.color,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _today.tip,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.txtPrimary(context),
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── Quick Quiz ────────────────────────────
                  _QuickQuiz(entry: _today),
                  const SizedBox(height: 20),

                  // ── XP Claim button ───────────────────────
                  _XpClaimButton(
                    xp: _today.xp,
                    claimed: _xpClaimed,
                    animation: _bounceAnim,
                    onClaim: _claimXp,
                    color: _today.color,
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_today.color, _today.color.withValues(alpha: 0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Word of the Day',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _dayLabel(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _HeaderBadge(
                    icon: Icons.calendar_today_rounded,
                    label: _dateLabel(),
                  ),
                  const SizedBox(width: 8),
                  _HeaderBadge(
                    icon: Icons.bolt_rounded,
                    label: '+${_today.xp} XP',
                  ),
                  const SizedBox(width: 8),
                  _HeaderBadge(
                    icon: Icons.translate_rounded,
                    label: _today.partOfSpeech,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _dayLabel() {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return 'Day ${DateTime.now().weekday} • ${days[DateTime.now().weekday - 1]}';
  }

  String _dateLabel() {
    final now = DateTime.now();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${now.day} ${months[now.month - 1]} ${now.year}';
  }
}

// ── Header Badge ──────────────────────────────────────────────────────────────

class _HeaderBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  const _HeaderBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 12),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Word Card ─────────────────────────────────────────────────────────────────

class _WordCard extends StatelessWidget {
  final _WordEntry entry;
  const _WordCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surf(context),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: entry.color.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: entry.bgColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(entry.emoji, style: const TextStyle(fontSize: 36)),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            entry.word,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: AppColors.txtPrimary(context),
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: entry.bgColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  entry.phonetic,
                  style: TextStyle(
                    fontSize: 13,
                    color: entry.color,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: entry.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  entry.partOfSpeech,
                  style: TextStyle(
                    fontSize: 11,
                    color: entry.color,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Section Card ──────────────────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surf(context),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowOf(context),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.txtPrimary(context),
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

// ── Highlighted Example ───────────────────────────────────────────────────────

class _HighlightedExample extends StatelessWidget {
  final String sentence;
  final String word;
  final Color color;
  const _HighlightedExample({
    required this.sentence,
    required this.word,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final lower = sentence.toLowerCase();
    final wordLower = word.toLowerCase();
    final idx = lower.indexOf(wordLower);
    if (idx == -1) {
      return Text(
        sentence,
        style: TextStyle(
          fontSize: 14,
          color: AppColors.txtPrimary(context),
          height: 1.6,
        ),
      );
    }
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: 14,
          color: AppColors.txtPrimary(context),
          height: 1.6,
        ),
        children: [
          TextSpan(text: sentence.substring(0, idx)),
          TextSpan(
            text: sentence.substring(idx, idx + word.length),
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w800,
              decoration: TextDecoration.underline,
              decorationColor: color,
            ),
          ),
          TextSpan(text: sentence.substring(idx + word.length)),
        ],
      ),
    );
  }
}

// ── Word Chip ─────────────────────────────────────────────────────────────────

class _WordChip extends StatelessWidget {
  final String label;
  final Color color;
  final Color bgColor;
  const _WordChip({
    required this.label,
    required this.color,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

// ── Quick Quiz ────────────────────────────────────────────────────────────────

class _QuickQuiz extends StatefulWidget {
  final _WordEntry entry;
  const _QuickQuiz({required this.entry});

  @override
  State<_QuickQuiz> createState() => _QuickQuizState();
}

class _QuickQuizState extends State<_QuickQuiz> {
  int? _selected;

  late final List<String> _shuffled = _buildOptions();

  List<String> _buildOptions() {
    final correct = widget.entry.definition.split(';').first.trim();
    final distractors = [
      'Having no clear purpose or meaning in a situation',
      'Relating to the physical world rather than the mind',
      'Showing excessive enthusiasm in an obvious way',
    ];
    final opts = [correct, ...distractors]..shuffle();
    return opts;
  }

  String get _correct => widget.entry.definition.split(';').first.trim();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surf(context),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowOf(context),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '🧩 Quick Quiz',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.txtPrimary(context),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: widget.entry.bgColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '+5 XP',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: widget.entry.color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'What is the best definition of "${widget.entry.word}"?',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.txtPrimary(context),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          ..._shuffled.asMap().entries.map((e) {
            final idx = e.key;
            final opt = e.value;
            final isCorrect = opt == _correct;
            final isSelected = _selected == idx;
            final answered = _selected != null;

            Color borderColor = AppColors.textHint.withValues(alpha: 0.3);
            Color bgColor = AppColors.bg(context);
            Color textColor = AppColors.txtPrimary(context);

            if (answered) {
              if (isCorrect) {
                borderColor = const Color(0xFF00897B);
                bgColor = const Color(0xFFD4F5EC);
                textColor = const Color(0xFF00897B);
              } else if (isSelected) {
                borderColor = Colors.red;
                bgColor = const Color(0xFFFFE0EC);
                textColor = Colors.red;
              }
            }

            return GestureDetector(
              onTap: answered ? null : () => setState(() => _selected = idx),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: borderColor, width: 1.5),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        opt,
                        style: TextStyle(
                          fontSize: 12,
                          color: textColor,
                          height: 1.4,
                          fontWeight: answered && isCorrect
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                    ),
                    if (answered && isCorrect)
                      const Icon(
                        Icons.check_circle_rounded,
                        color: Color(0xFF00897B),
                        size: 18,
                      ),
                    if (answered && isSelected && !isCorrect)
                      const Icon(
                        Icons.cancel_rounded,
                        color: Colors.red,
                        size: 18,
                      ),
                  ],
                ),
              ),
            );
          }),
          if (_selected != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _shuffled[_selected!] == _correct
                    ? const Color(0xFFD4F5EC)
                    : const Color(0xFFFFE0EC),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _shuffled[_selected!] == _correct
                    ? '🎉 Correct! "${widget.entry.word}" means: $_correct.'
                    : '❌ Not quite. The correct answer is highlighted above.',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _shuffled[_selected!] == _correct
                      ? const Color(0xFF00897B)
                      : Colors.red,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── XP Claim Button ───────────────────────────────────────────────────────────

class _XpClaimButton extends StatelessWidget {
  final int xp;
  final bool claimed;
  final Animation<double> animation;
  final VoidCallback onClaim;
  final Color color;

  const _XpClaimButton({
    required this.xp,
    required this.claimed,
    required this.animation,
    required this.onClaim,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: claimed ? animation : const AlwaysStoppedAnimation(1.0),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: claimed ? null : onClaim,
          style: ElevatedButton.styleFrom(
            backgroundColor: claimed ? const Color(0xFF00897B) : color,
            disabledBackgroundColor: const Color(0xFF00897B),
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          child: Text(
            claimed ? '✅ +$xp XP Claimed!' : '🎁 Claim +$xp XP',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
