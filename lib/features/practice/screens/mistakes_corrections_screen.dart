import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class MistakesCorrectionsScreen extends StatelessWidget {
  const MistakesCorrectionsScreen({super.key});

  final _mistakes = const [
    _Mistake(
      original: 'I was went to the café yesterday.',
      corrected: 'I went to the café yesterday.',
      explanation: 'Avoid using "was" with the past simple tense.',
      type: 'Grammar',
    ),
    _Mistake(
      original: 'The waiter, he brought me a wrong order.',
      corrected: 'The waiter brought me the wrong order.',
      explanation: 'Don\'t repeat the subject with a pronoun.',
      type: 'Structure',
    ),
    _Mistake(
      original: 'I am not very much agree with that.',
      corrected: 'I don\'t agree with that very much.',
      explanation: '"Agree" is a verb, not an adjective.',
      type: 'Vocabulary',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18),
          onPressed: () => context.go('/examine'),
        ),
        title: const Text('Mistakes & Corrections', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ScoreBanner(),
                  const SizedBox(height: 24),
                  const Text('What to fix', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                  const SizedBox(height: 12),
                  ..._mistakes.map((m) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _MistakeCard(mistake: m),
                  )),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
            child: ElevatedButton(
              onPressed: () => context.go('/detailed-feedback'),
              child: const Text('See Detailed Feedback'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your Score', style: TextStyle(fontSize: 13, color: AppColors.primary)),
                SizedBox(height: 4),
                Text('78 / 100', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.primary)),
                SizedBox(height: 4),
                Text('Good job! 3 corrections found', style: TextStyle(fontSize: 13, color: AppColors.textGrey)),
              ],
            ),
          ),
          const Text('👏', style: TextStyle(fontSize: 48)),
        ],
      ),
    );
  }
}

class _Mistake {
  final String original;
  final String corrected;
  final String explanation;
  final String type;
  const _Mistake({required this.original, required this.corrected, required this.explanation, required this.type});
}

class _MistakeCard extends StatelessWidget {
  final _Mistake mistake;
  const _MistakeCard({required this.mistake});

  Color get _typeColor {
    switch (mistake.type) {
      case 'Grammar': return const Color(0xFFFF6B6B);
      case 'Structure': return const Color(0xFFFFB347);
      default: return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: _typeColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(mistake.type, style: TextStyle(fontSize: 11, color: _typeColor, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.cancel_outlined, size: 16, color: Color(0xFFFF3B30)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  mistake.original,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFFFF3B30),
                    decoration: TextDecoration.lineThrough,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.check_circle_outline, size: 16, color: AppColors.success),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  mistake.corrected,
                  style: const TextStyle(fontSize: 14, color: AppColors.success, fontWeight: FontWeight.w600, height: 1.4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(color: AppColors.border),
          const SizedBox(height: 8),
          Text(mistake.explanation, style: const TextStyle(fontSize: 13, color: AppColors.textGrey, height: 1.4)),
        ],
      ),
    );
  }
}
