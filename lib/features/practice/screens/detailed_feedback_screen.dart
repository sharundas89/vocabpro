import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class DetailedFeedbackScreen extends StatelessWidget {
  const DetailedFeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18),
          onPressed: () => context.go('/mistakes'),
        ),
        title: const Text('Detailed Feedback', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _OverallScore(),
            const SizedBox(height: 24),
            const Text('Performance Breakdown', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textDark)),
            const SizedBox(height: 16),
            _ScoreRow('Vocabulary', 82, AppColors.primary),
            _ScoreRow('Grammar', 70, const Color(0xFF4ECDC4)),
            _ScoreRow('Fluency', 65, const Color(0xFFFFB347)),
            _ScoreRow('Pronunciation', 78, const Color(0xFF00A878)),
            const SizedBox(height: 24),
            const Text('ELA\'s Feedback', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textDark)),
            const SizedBox(height: 12),
            _FeedbackCard(
              emoji: '💪',
              title: 'Strengths',
              points: [
                'Good use of descriptive vocabulary',
                'Clear sentence structure overall',
                'Appropriate tone for the situation',
              ],
              color: AppColors.success,
            ),
            const SizedBox(height: 12),
            _FeedbackCard(
              emoji: '📈',
              title: 'Areas to Improve',
              points: [
                'Avoid repeating subject pronouns',
                'Practice past tense formations',
                'Reduce filler words like "um", "uh"',
              ],
              color: AppColors.primary,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => context.go('/home'),
              child: const Text('Back to Home'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => context.go('/examine'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                side: const BorderSide(color: AppColors.primary),
                foregroundColor: AppColors.primary,
              ),
              child: const Text('Try Again', style: TextStyle(fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _OverallScore extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6B4EFF), Color(0xFF9B59B6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Overall Score', style: TextStyle(color: Colors.white70, fontSize: 13)),
                SizedBox(height: 4),
                Text('78%', style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w800)),
                SizedBox(height: 8),
                Text('Great effort! Keep practicing.', style: TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            ),
          ),
          const Text('🏆', style: TextStyle(fontSize: 56)),
        ],
      ),
    );
  }
}

class _ScoreRow extends StatelessWidget {
  final String label;
  final int score;
  final Color color;
  const _ScoreRow(this.label, this.score, this.color);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          SizedBox(width: 120, child: Text(label, style: const TextStyle(fontSize: 14, color: AppColors.textDark, fontWeight: FontWeight.w500))),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: score / 100,
                backgroundColor: color.withOpacity(0.15),
                color: color,
                minHeight: 8,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text('$score%', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: color)),
        ],
      ),
    );
  }
}

class _FeedbackCard extends StatelessWidget {
  final String emoji;
  final String title;
  final List<String> points;
  final Color color;
  const _FeedbackCard({required this.emoji, required this.title, required this.points, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: color)),
            ],
          ),
          const SizedBox(height: 12),
          ...points.map((p) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  margin: const EdgeInsets.only(top: 6, right: 10),
                  decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                ),
                Expanded(child: Text(p, style: const TextStyle(fontSize: 14, color: AppColors.textDark, height: 1.4))),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
