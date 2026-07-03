import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

// Mock user/account data. Replace with a real user model once
// GET /me (or similar) is available.
class _MockUser {
  static const name = 'Alex Johnson';
  static const plan = 'Free Trial';
  static const planDescription =
      "His ambition drove him to work late\nevery night until the project was complete.";
  static const appVersion = 'Version 1.0';
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18),
          onPressed: () => context.go('/home'),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionLabel('Account'),
            const SizedBox(height: 10),
            _ProfileCard(
              child: _NavRow(
                icon: Icons.person_outline,
                label: _MockUser.name,
                // TODO: navigate to an edit-profile screen once designed/available.
                onTap: () {},
              ),
            ),
            const SizedBox(height: 30),
            _SectionLabel('Current plan'),
            const SizedBox(height: 10),
            _ProfileCard(
              child: Column(
                children: [
                  const Text(
                    _MockUser.plan,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    _MockUser.planDescription,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: AppColors.profileMutedText, height: 1.3),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, Color(0xFFFF484B)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(30),
                          // Pushed so the close button on the Premium screen can pop back here.
                          onTap: () => context.push('/premium'),
                          child: const Center(
                            child: Text(
                              'Try premium @ ₹299 only',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            _SectionLabel('Help center'),
            const SizedBox(height: 10),
            _ProfileCard(
              child: Column(
                children: [
                  const Text(
                    'Need help?',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Get in touch with our support team',
                    style: TextStyle(fontSize: 13, color: AppColors.profileMutedText),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: 212,
                    height: 40,
                    child: Material(
                      color: AppColors.whatsappGreen,
                      borderRadius: BorderRadius.circular(30),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(30),
                        // TODO: launch WhatsApp support chat via url_launcher once the
                        // support number/deep link is provided by the backend team.
                        onTap: () {},
                        child: const Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.chat, color: Colors.white, size: 18),
                              SizedBox(width: 8),
                              Text(
                                'Connect on Whatsapp',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            _ProfileCard(
              padding: const EdgeInsets.all(13),
              child: Column(
                children: [
                  _NavRow(
                    icon: Icons.notifications_none,
                    label: 'FAQ',
                    // TODO: navigate to an FAQ/help-articles screen once content is available.
                    onTap: () {},
                  ),
                  const SizedBox(height: 8),
                  _NavRow(
                    icon: Icons.logout,
                    label: 'Log out',
                    iconBg: AppColors.logoutBg,
                    iconColor: AppColors.logoutText,
                    labelColor: AppColors.logoutText,
                    trailing: Icons.north_east,
                    onTap: () => _confirmLogout(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  Text(
                    'VOCAB PRO',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                      color: AppColors.textDark.withValues(alpha: 0.4),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _MockUser.appVersion,
                    style: TextStyle(fontSize: 13, color: AppColors.textDark.withValues(alpha: 0.4)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Log out'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              // TODO: clear auth session/token via the auth service, then call
              // POST /auth/logout (or equivalent) before returning to sign-in.
              context.go('/phone');
            },
            child: const Text('Log out', style: TextStyle(color: AppColors.logoutText)),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textDark),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  const _ProfileCard({required this.child, this.padding = const EdgeInsets.all(16)});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.profileCardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2BFB6).withValues(alpha: 0.1)),
      ),
      child: child,
    );
  }
}

class _NavRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color iconBg;
  final Color iconColor;
  final Color labelColor;
  final IconData trailing;

  const _NavRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconBg = Colors.white,
    this.iconColor = AppColors.textDark,
    this.labelColor = AppColors.textDark,
    this.trailing = Icons.chevron_right,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(32),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
                    child: Icon(icon, size: 18, color: iconColor),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    label,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: labelColor),
                  ),
                ],
              ),
              Icon(trailing, size: 16, color: labelColor),
            ],
          ),
        ),
      ),
    );
  }
}
