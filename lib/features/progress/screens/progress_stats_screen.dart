import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class ProgressStatsScreen extends StatelessWidget {
  const ProgressStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18),
          onPressed: () => context.go('/home'),
        ),
        title: const Text('Progress & Stats', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _WeeklyOverview(),
            const SizedBox(height: 24),
            const Text('This Week', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textDark)),
            const SizedBox(height: 16),
            _WeeklyChart(),
            const SizedBox(height: 24),
            const Text('Stats Overview', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textDark)),
            const SizedBox(height: 16),
            _StatsGrid(),
            const SizedBox(height: 24),
            const Text('Skill Progress', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textDark)),
            const SizedBox(height: 16),
            _SkillProgress('Vocabulary', 72, AppColors.primary),
            _SkillProgress('Grammar', 65, const Color(0xFF4ECDC4)),
            _SkillProgress('Fluency', 58, const Color(0xFFFFB347)),
            _SkillProgress('Pronunciation', 70, const Color(0xFF00A878)),
            const SizedBox(height: 24),
            const Text('Recent Sessions', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textDark)),
            const SizedBox(height: 16),
            _SessionsList(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _WeeklyOverview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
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
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Weekly Progress', style: TextStyle(color: Colors.white70, fontSize: 13)),
                SizedBox(height: 4),
                Text('Level B1', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                SizedBox(height: 8),
                Text('🔥 7 day streak · 420 XP this week', style: TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            ),
          ),
          Column(
            children: [
              const Text('68%', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800)),
              const Text('to B2', style: TextStyle(color: Colors.white70, fontSize: 12)),
              const SizedBox(height: 8),
              SizedBox(
                width: 60,
                height: 60,
                child: CircularProgressIndicator(
                  value: 0.68,
                  backgroundColor: Colors.white24,
                  color: Colors.white,
                  strokeWidth: 6,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WeeklyChart extends StatelessWidget {
  final _days = const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  final _values = const [0.6, 0.4, 0.8, 0.5, 1.0, 0.7, 0.3];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(_days.length, (i) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 28,
              height: 80 * _values[i],
              decoration: BoxDecoration(
                color: i == 4 ? AppColors.primary : AppColors.primaryLight,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            const SizedBox(height: 6),
            Text(_days[i], style: TextStyle(fontSize: 11, color: i == 4 ? AppColors.primary : AppColors.textGrey)),
          ],
        )),
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  final _stats = const [
    ('🎯', '24', 'Sessions'),
    ('📚', '186', 'Words'),
    ('⏱', '8h 20m', 'Practice'),
    ('✅', '78%', 'Accuracy'),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.8,
      children: _stats.map((s) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(s.$1, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 4),
            Text(s.$2, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textDark)),
            Text(s.$3, style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
          ],
        ),
      )).toList(),
    );
  }
}

class _SkillProgress extends StatelessWidget {
  final String label;
  final int score;
  final Color color;
  const _SkillProgress(this.label, this.score, this.color);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
              Text('$score%', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: color)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: score / 100,
              backgroundColor: color.withOpacity(0.15),
              color: color,
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }
}

class _SessionsList extends StatelessWidget {
  final _sessions = const [
    ('💬', 'Café Conversation', 'Score: 78% · 12 mins', '2h ago'),
    ('📖', 'Vocabulary Practice', '8 words · B1 level', 'Yesterday'),
    ('🎯', 'Grammar Exercise', 'Score: 85% · 8 mins', '2 days ago'),
    ('💼', 'Workplace English', 'Score: 72% · 15 mins', '3 days ago'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _sessions.map((s) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Text(s.$1, style: const TextStyle(fontSize: 22)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.$2, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
                    Text(s.$3, style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
                  ],
                ),
              ),
              Text(s.$4, style: const TextStyle(fontSize: 12, color: AppColors.textLight)),
            ],
          ),
        ),
      )).toList(),
    );
  }
}
