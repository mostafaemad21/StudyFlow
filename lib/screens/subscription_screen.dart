import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_header.dart';

class SubscriptionScreen extends StatelessWidget {
  final bool premium;
  final VoidCallback onTogglePremium;

  const SubscriptionScreen({
    super.key,
    required this.premium,
    required this.onTogglePremium,
  });

  @override
  Widget build(BuildContext context) {
    const features = [
      'AI-powered adaptive study plans',
      'Accurate grade prediction per subject',
      'Smart rescheduling before exams',
      'Weak-area detection & insights',
      'Focus tracking and productivity stats',
    ];

    return Scaffold(
      body: Column(
        children: [
          const GradientHeader(
            title: 'Go Premium',
            subtitle: 'Stop guessing your grades. Start controlling them.',
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: const Color(0xFFFDE68A)),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.workspace_premium,
                          color: AppColors.amber, size: 50),
                      const SizedBox(height: 12),
                      const Text(
                        'StudyFlow Premium',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 10),

                      /// 💰 السعر
                      const Text(
                        r'$5/month',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 44,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const Text(
                        'or \$25 per semester',
                        style: TextStyle(color: AppColors.muted),
                      ),

                      const SizedBox(height: 8),

                      /// 🔥 Conversion line
                      const Text(
                        'Start 3-day free trial • Cancel anytime',
                        style: TextStyle(
                          color: AppColors.muted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 18),

                      /// ⭐ Features
                      ...features.map(
                        (f) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            children: [
                              const Icon(Icons.check_circle,
                                  color: AppColors.green),
                              const SizedBox(width: 10),
                              Expanded(child: Text(f)),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// 🚀 زرار الدفع
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          onPressed: onTogglePremium,
                          icon: const Icon(Icons.workspace_premium),
                          label: Text(
                            premium
                                ? 'You are premium ✓'
                                : 'Start free trial',
                            style:
                                const TextStyle(fontWeight: FontWeight.w900),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                /// 🔥 Testimonials (Animation)
                const SizedBox(height: 20),
                SizedBox(
                  height: 120,
                  child: PageView(
                    children: const [
                      _TestimonialCard(
                        text:
                            "Raised my grade from 60% to 85% in one semester!",
                        name: "Ahmed – Engineering",
                      ),
                      _TestimonialCard(
                        text:
                            "I finally stopped procrastinating and focused daily.",
                        name: "Sara – Medical student",
                      ),
                      _TestimonialCard(
                        text: "The prediction feature is scary accurate!",
                        name: "Omar – CS student",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  final String text;
  final String name;

  const _TestimonialCard({
    required this.text,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '"$text"',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            name,
            style: const TextStyle(
              color: AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}