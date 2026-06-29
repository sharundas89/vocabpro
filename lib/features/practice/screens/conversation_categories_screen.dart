import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class ConversationCategoriesScreen extends StatelessWidget {
  const ConversationCategoriesScreen({super.key});

  final _categories = const [
    _Category('☕', 'Daily Conversations', 'Greetings, small talk', Color(0xFFFF6B6B)),
    _Category('💼', 'Workplace English', 'Meetings, emails, calls', Color(0xFF4ECDC4)),
    _Category('✈️', 'Travel & Tourism', 'Airports, hotels, directions', Color(0xFF6B4EFF)),
    _Category('🛒', 'Shopping & Dining', 'Orders, complaints, returns', Color(0xFFFFB347)),
    _Category('🏥', 'Health & Medical', 'Doctor visits, symptoms', Color(0xFF00A878)),
    _Category('🎓', 'Academic English', 'Presentations, discussions', Color(0xFFFF6B9D)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18),
          onPressed: () => context.go('/home'),
        ),
        title: const Text('Real Conversations', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Choose a situation to practice',
              style: TextStyle(fontSize: 15, color: AppColors.textGrey),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.9,
                children: _categories.map((c) => _CategoryCard(
                  category: c,
                  onTap: () => context.go('/examine'),
                )).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Category {
  final String emoji;
  final String title;
  final String subtitle;
  final Color color;
  const _Category(this.emoji, this.title, this.subtitle, this.color);
}

class _CategoryCard extends StatelessWidget {
  final _Category category;
  final VoidCallback onTap;
  const _CategoryCard({required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: category.color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: category.color.withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: category.color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(child: Text(category.emoji, style: const TextStyle(fontSize: 24))),
            ),
            const SizedBox(height: 12),
            Text(category.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textDark, height: 1.3)),
            const SizedBox(height: 4),
            Text(category.subtitle, style: const TextStyle(fontSize: 12, color: AppColors.textGrey, height: 1.3)),
          ],
        ),
      ),
    );
  }
}
