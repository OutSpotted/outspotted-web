import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/common.dart';

class HowItWorksSection extends StatelessWidget {
  const HowItWorksSection({super.key});

  static const _steps = [
    (
      'Turn on location',
      'We use your location to show live events and trending spots nearby.',
    ),
    (
      'Pick your vibe',
      'Set your vibe and music preferences, then browse the map or the list of spots.',
    ),
    (
      'Check it, then go',
      'Open a spot, look at the live photos and reviews, and get directions straight there.',
    ),
  ];

  // From assets/data/vibes.json in the app.
  static const _vibes = [
    'wild', 'mellow', 'romantic', 'fun', 'chill', 'dance', 'exclusive',
    'formal', 'adventurous', 'luxury', 'vibrant', 'party', 'jazzy',
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < Breakpoints.mobile;

    return Section(
      alt: true,
      child: Column(
        children: [
          const SectionHeading(
            eyebrow: 'How it works',
            title: 'From couch to dance floor in three steps',
          ),
          ResponsiveGrid(
            columns: isMobile ? 1 : 3,
            spacing: isMobile ? 40 : 24,
            children: [
              for (var i = 0; i < _steps.length; i++)
                _Step(number: i + 1, title: _steps[i].$1, body: _steps[i].$2),
            ],
          ),
          const SizedBox(height: 64),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [for (final v in _vibes) _VibeChip(v)],
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.number, required this.title, required this.body});

  final int number;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2),
            ),
            child: Text(
              '$number',
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            body,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              height: 1.6,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _VibeChip extends StatelessWidget {
  const _VibeChip(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.textMuted,
        ),
      ),
    );
  }
}
