import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              _Header(),
              const SizedBox(height: 24),
              _DailyStreakCard(),
              const SizedBox(height: 24),
              _SectionTitle('Practice Today', onTap: () {}),
              const SizedBox(height: 12),
              _PracticeCards(),
              const SizedBox(height: 24),
              _SectionTitle('Vocabulary', onTap: () => context.go('/vocabulary')),
              const SizedBox(height: 12),
              _VocabPreview(),
              const SizedBox(height: 24),
              _SectionTitle('Recent Activity', onTap: () => context.go('/progress')),
              const SizedBox(height: 12),
              _RecentActivity(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _BottomNav(
        currentIndex: _currentIndex,
        onTap: (i) {
          setState(() => _currentIndex = i);
          if (i == 1) context.go('/vocabulary');
          if (i == 2) context.go('/conversation-categories');
          if (i == 3) context.go('/progress');
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Good morning! 👋', style: TextStyle(fontSize: 14, color: AppColors.textGrey)),
              const SizedBox(height: 4),
              const Text('Ready to learn?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textDark)),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => context.push('/profile'),
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}

class _DailyStreakCard extends StatelessWidget {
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
                Text('🔥 Day Streak', style: TextStyle(color: Colors.white70, fontSize: 13)),
                SizedBox(height: 4),
                Text('7 Days', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),
                SizedBox(height: 8),
                Text("You're on a roll! Keep going!", style: TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            ),
          ),
          Column(
            children: List.generate(7, (i) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: i < 6 ? Colors.white : Colors.white38,
                  shape: BoxShape.circle,
                ),
              ),
            )),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  const _SectionTitle(this.title, {required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textDark)),
        GestureDetector(
          onTap: onTap,
          child: const Text('See all', style: TextStyle(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w500)),
        ),
      ],
    );
  }
}

class _PracticeCards extends StatelessWidget {
  final _cards = const [
    ('💬', 'Conversation', 'Real-life situations', '/conversation-categories'),
    ('📝', 'Vocabulary', 'Learn new words', '/vocabulary'),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: _cards.map((c) => Expanded(
        child: Padding(
          padding: EdgeInsets.only(right: c == _cards.last ? 0 : 12),
          child: GestureDetector(
            onTap: () => context.go(c.$4),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(c.$1, style: const TextStyle(fontSize: 28)),
                  const SizedBox(height: 8),
                  Text(c.$2, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                  const SizedBox(height: 4),
                  Text(c.$3, style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
                ],
              ),
            ),
          ),
        ),
      )).toList(),
    );
  }
}

class _VocabPreview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(child: Text('📚', style: TextStyle(fontSize: 24))),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ephemeral', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                SizedBox(height: 2),
                Text('Lasting for a very short time', style: TextStyle(fontSize: 13, color: AppColors.textGrey)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textLight),
        ],
      ),
    );
  }
}

class _RecentActivity extends StatelessWidget {
  final _activities = const [
    ('✅', 'Conversation practice', 'Completed · 12 mins ago'),
    ('📖', 'Vocabulary session', '8 words learned · 1h ago'),
    ('🎯', 'Grammar check', 'Score: 85% · Yesterday'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _activities.map((a) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            Text(a.$1, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(a.$2, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
                  Text(a.$3, style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
                ],
              ),
            ),
          ],
        ),
      )).toList(),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _BottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textLight,
      selectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
      unselectedLabelStyle: const TextStyle(fontSize: 11),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.menu_book_outlined), activeIcon: Icon(Icons.menu_book), label: 'Vocab'),
        BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), activeIcon: Icon(Icons.chat_bubble), label: 'Practice'),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined), activeIcon: Icon(Icons.bar_chart), label: 'Progress'),
      ],
    );
  }
}
