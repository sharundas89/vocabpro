import 'package:go_router/go_router.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/phone_screen.dart';
import '../../features/auth/screens/otp_screen.dart';
import '../../features/onboarding/screens/ela_intro_screen.dart';
import '../../features/onboarding/screens/analyzing_screen.dart';
import '../../features/onboarding/screens/english_snapshot_screen.dart';
import '../../features/onboarding/screens/what_learning_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/vocabulary/screens/vocabulary_collection_screen.dart';
import '../../features/practice/screens/conversation_categories_screen.dart';
import '../../features/practice/screens/examine_user_screen.dart';
import '../../features/practice/screens/user_recording_screen.dart';
import '../../features/practice/screens/mistakes_corrections_screen.dart';
import '../../features/practice/screens/detailed_feedback_screen.dart';
import '../../features/progress/screens/progress_stats_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/profile/screens/premium_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (_, __) => const SplashScreen()),
    GoRoute(path: '/phone', builder: (_, __) => const PhoneScreen()),
    GoRoute(path: '/otp', builder: (_, state) => OtpScreen(phone: state.uri.queryParameters['phone'] ?? '')),
    GoRoute(path: '/ela-intro', builder: (_, __) => const ElaIntroScreen()),
    GoRoute(path: '/analyzing', builder: (_, __) => const AnalyzingScreen()),
    GoRoute(path: '/english-snapshot', builder: (_, __) => const EnglishSnapshotScreen()),
    GoRoute(path: '/what-learning', builder: (_, __) => const WhatLearningScreen()),
    GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
    GoRoute(path: '/vocabulary', builder: (_, __) => const VocabularyCollectionScreen()),
    GoRoute(path: '/conversation-categories', builder: (_, __) => const ConversationCategoriesScreen()),
    GoRoute(path: '/examine', builder: (_, __) => const ExamineUserScreen()),
    GoRoute(path: '/recording', builder: (_, __) => const UserRecordingScreen()),
    GoRoute(path: '/mistakes', builder: (_, __) => const MistakesCorrectionsScreen()),
    GoRoute(path: '/detailed-feedback', builder: (_, __) => const DetailedFeedbackScreen()),
    GoRoute(path: '/progress', builder: (_, __) => const ProgressStatsScreen()),
    GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
    GoRoute(path: '/premium', builder: (_, __) => const PremiumScreen()),
  ],
);
