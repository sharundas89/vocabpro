import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class WhatLearningScreen extends StatefulWidget {
  const WhatLearningScreen({super.key});

  @override
  State<WhatLearningScreen> createState() => _WhatLearningScreenState();
}

class _WhatLearningScreenState extends State<WhatLearningScreen> {
  final _goals = [
    _Goal('🗣️', 'Speak confidently', 'Improve conversation skills'),
    _Goal('💼', 'Career growth', 'English for work & interviews'),
    _Goal('✈️', 'Travel & explore', 'Communicate while abroad'),
    _Goal('📚', 'Academic success', 'Writing, reading, exams'),
    _Goal('🎬', 'Media & entertainment', 'Understand movies & songs'),
    _Goal('🤝', 'Make connections', 'Build international friendships'),
  ];

  String? _selected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 48),
              const Text(
                'What are you\nlearning for?',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "We'll personalize your learning journey",
                style: TextStyle(fontSize: 15, color: AppColors.textGrey),
              ),
              const SizedBox(height: 32),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.1,
                  children: _goals.map((g) => _GoalCard(
                    goal: g,
                    isSelected: _selected == g.title,
                    onTap: () => setState(() => _selected = g.title),
                  )).toList(),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _selected != null ? () => context.go('/home') : null,
                child: const Text("Continue"),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _Goal {
  final String emoji;
  final String title;
  final String subtitle;
  _Goal(this.emoji, this.title, this.subtitle);
}

class _GoalCard extends StatelessWidget {
  final _Goal goal;
  final bool isSelected;
  final VoidCallback onTap;
  const _GoalCard({required this.goal, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryLight : AppColors.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(goal.emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 8),
            Text(goal.title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: isSelected ? AppColors.primary : AppColors.textDark)),
            const SizedBox(height: 4),
            Text(goal.subtitle, style: const TextStyle(fontSize: 12, color: AppColors.textGrey, height: 1.3)),
          ],
        ),
      ),
    );
  }
}
