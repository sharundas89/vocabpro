import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

// Mock pricing/plan data. Replace with real values once the billing
// service exposes GET /premium/plans (or similar).
class _MockPlan {
  static const durationLabel = '3 months Premium';
  static const price = '₹299.00';
  static const originalPrice = '₹599';
  static const savePercent = 'Save 50%';
}

class _Feature {
  final IconData icon;
  final String title;
  final String description;
  const _Feature(this.icon, this.title, this.description);
}

const _features = [
  _Feature(Icons.bolt, 'Unlimited Conversations',
      'Talk with AI as much as you want, anytime you want. No daily caps on learning.'),
  _Feature(Icons.calendar_today, 'Daily Vocabulary Boost',
      'Learn more words with smart quizzes, examples, and contextual usage cases.'),
  _Feature(Icons.lock_outline, 'Personalized Feedback',
      'Get detailed feedback on your speaking, grammar, and pronunciation accuracy.'),
  _Feature(Icons.mic_none, 'Voice & accent analysis',
      'Learn more words with smart quizzes, examples, and contextual usage cases.'),
];

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(child: _HeaderVisual()),
          _CheckoutFooter(),
        ],
      ),
    );
  }
}

class _HeaderVisual extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF3C0800), Colors.black],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 40,
            right: -60,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
              child: Container(
                width: 220,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.premiumAccent.withValues(alpha: 0.35),
                ),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _CloseButton(),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.premiumAccent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: AppColors.premiumAccent.withValues(alpha: 0.4)),
                    ),
                    child: Text(
                      'PREMIUM',
                      style: TextStyle(
                        color: AppColors.premiumAccent,
                        fontSize: 10,
                        letterSpacing: 1,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Unlock your English potential ✨',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.premiumHeadline,
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Practice more, learn faster and speak confidently with AI-powered personalized coaching tailored just for you.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFFFD2C9).withValues(alpha: 0.7),
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.05,
                    children: _features.map((f) => _FeatureCard(f)).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final _Feature feature;
  const _FeatureCard(this.feature);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(feature.icon, color: AppColors.premiumAccent, size: 22),
          const SizedBox(height: 10),
          Text(
            feature.title,
            style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600, height: 1.25),
          ),
          const SizedBox(height: 6),
          Text(
            feature.description,
            style: const TextStyle(color: Color(0xFF9E807A), fontSize: 11, height: 1.3),
          ),
        ],
      ),
    );
  }
}

class _CloseButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.2),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => context.canPop() ? context.pop() : context.go('/profile'),
        child: const Padding(
          padding: EdgeInsets.all(12),
          child: Icon(Icons.close, color: Colors.white, size: 16),
        ),
      ),
    );
  }
}

class _CheckoutFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _MockPlan.durationLabel,
            style: TextStyle(fontSize: 16, color: AppColors.profileMutedText.withValues(alpha: 0.7), fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                _MockPlan.price,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: AppColors.textDark),
              ),
              const SizedBox(width: 6),
              Text(
                _MockPlan.originalPrice,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textGrey,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            decoration: BoxDecoration(color: AppColors.badgeBg, borderRadius: BorderRadius.circular(20)),
            child: Text(
              _MockPlan.savePercent,
              style: TextStyle(color: AppColors.badgeText, fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: Material(
              color: AppColors.premiumAccent,
              borderRadius: BorderRadius.circular(999),
              child: InkWell(
                borderRadius: BorderRadius.circular(999),
                // TODO: wire up to the payment gateway SDK (e.g. Razorpay/Stripe)
                // and call POST /premium/purchase on success to unlock entitlements.
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Purchase now',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: const Icon(Icons.arrow_forward, size: 16, color: AppColors.premiumAccent),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Cancel anytime in your playstore settings.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: AppColors.profileMutedText.withValues(alpha: 0.6)),
          ),
        ],
      ),
    );
  }
}
