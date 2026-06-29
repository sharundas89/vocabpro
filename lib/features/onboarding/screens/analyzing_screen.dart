import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class AnalyzingScreen extends StatefulWidget {
  const AnalyzingScreen({super.key});

  @override
  State<AnalyzingScreen> createState() => _AnalyzingScreenState();
}

class _AnalyzingScreenState extends State<AnalyzingScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  int _currentStep = 2;

  final List<_AnalysisStep> _steps = [
    _AnalysisStep('Analyzing vocabulary', true),
    _AnalysisStep('Checking grammar & structure', true),
    _AnalysisStep('Evaluating fluency & coherence', false, isActive: true),
    _AnalysisStep('Assessing pronunciation', false),
    _AnalysisStep('Calculating your level', false),
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    Timer.periodic(const Duration(seconds: 1), (t) {
      if (_currentStep >= _steps.length - 1) {
        t.cancel();
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) context.go('/english-snapshot');
        });
        return;
      }
      setState(() {
        _steps[_currentStep].isDone = true;
        _steps[_currentStep].isActive = false;
        _currentStep++;
        _steps[_currentStep].isActive = true;
      });
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 48),
              const Text(
                'Analyzing',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "I'm analyzing your responses...",
                style: TextStyle(fontSize: 15, color: AppColors.textGrey),
              ),
              const SizedBox(height: 40),
              _AnimatedOrb(controller: _pulseController),
              const SizedBox(height: 48),
              ..._steps.map((s) => _StepRow(step: s)),
              const Spacer(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.timer_outlined, size: 18, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text(
                      'This will take a few seconds...',
                      style: TextStyle(fontSize: 14, color: AppColors.primary, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnalysisStep {
  String label;
  bool isDone;
  bool isActive;
  _AnalysisStep(this.label, this.isDone, {this.isActive = false});
}

class _StepRow extends StatelessWidget {
  final _AnalysisStep step;
  const _StepRow({required this.step});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          _StepIcon(isDone: step.isDone, isActive: step.isActive),
          const SizedBox(width: 16),
          Text(
            step.label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: step.isActive ? FontWeight.w700 : FontWeight.w400,
              color: step.isDone || step.isActive ? AppColors.textDark : AppColors.textLight,
            ),
          ),
        ],
      ),
    );
  }
}

class _StepIcon extends StatelessWidget {
  final bool isDone;
  final bool isActive;
  const _StepIcon({required this.isDone, required this.isActive});

  @override
  Widget build(BuildContext context) {
    if (isDone) {
      return Container(
        width: 28,
        height: 28,
        decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
        child: const Icon(Icons.check, color: Colors.white, size: 16),
      );
    }
    if (isActive) {
      return SizedBox(
        width: 28,
        height: 28,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: AppColors.primary,
          backgroundColor: AppColors.primaryLight,
        ),
      );
    }
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border, width: 1.5),
      ),
    );
  }
}

class _AnimatedOrb extends StatelessWidget {
  final AnimationController controller;
  const _AnimatedOrb({required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        final scale = 1.0 + 0.05 * (0.5 - (controller.value - 0.5).abs()) * 2;
        return Transform.scale(
          scale: scale,
          child: Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border, width: 1),
            ),
            child: Center(
              child: Container(
                width: 130,
                height: 130,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFFF6B6B), Color(0xFFFF8C42), Color(0xFF9B59B6), Color(0xFF6B4EFF)],
                  ),
                ),
                child: const Center(
                  child: Icon(Icons.auto_awesome, color: Colors.white, size: 40),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
