import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ProgressBar extends StatelessWidget {
  final int value;

  const ProgressBar({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    final width = value.clamp(0, 100) / 100;

    return ClipRRect(
      borderRadius: BorderRadius.circular(99),
      child: LinearProgressIndicator(
        minHeight: 9,
        value: width,
        color: AppColors.primary,
        backgroundColor: const Color(0xFFE2E8F0),
      ),
    );
  }
}
