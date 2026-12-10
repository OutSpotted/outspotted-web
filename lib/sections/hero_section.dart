import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/common.dart';
import '../widgets/phone_mockup.dart';
import 'header.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onNavigate});

  final ValueChanged<NavTarget> onNavigate;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final stacked = width < Breakpoints.tablet;
    final isMobile = width < Breakpoints.mobile;

    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Eyebrow('Happening now near you', live: true),
        const SizedBox(height: 18),
        Text.rich(
          const TextSpan(
            text: 'Find your vibe, ',
            children: [
              TextSpan(
                text: 'live.',
                style: TextStyle(color: AppColors.primary),
              ),
            ],
          ),
          style: TextStyle(
            fontSize: isMobile ? 40 : 64,
            fontWeight: FontWeight.w800,
            letterSpacing: -1.2,
            height: 1.1,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 20),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: const Text(
            "OutSpotted shows you what's going on at bars, clubs and lounges "
            'around you right now. See live photos from people who are there, '
            'check the vibe, and pick your spot before you leave the house.',
            style: TextStyle(
              fontSize: 18,
              height: 1.6,
              color: AppColors.textMuted,
            ),
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            AppButton(
              label: 'Download OutSpotted',
              onPressed: () => onNavigate(NavTarget.download),
            ),
            AppButton(
              label: 'See how it works',
              style: AppButtonStyle.ghost,
              onPressed: () => onNavigate(NavTarget.howItWorks),
            ),
          ],
        ),
        const SizedBox(height: 18),
        const Text(
          'Free to download. 18+ only.',
          style: TextStyle(fontSize: 14, color: AppColors.textMuted),
        ),
      ],
    );

    return Stack(
      children: [
        // Indigo glow in the top-right corner
        Positioned(
          top: -160,
          right: -120,
          child: IgnorePointer(
            child: Container(
              width: 720,
              height: 720,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withValues(alpha: 0.35),
                    AppColors.primary.withValues(alpha: 0),
                  ],
                  stops: const [0, 0.65],
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            top: stacked ? 48 : 80,
            bottom: stacked ? 72 : 96,
          ),
          child: ContentWidth(
            child: stacked
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [copy, const SizedBox(height: 48), const PhoneMockup()],
                  )
                : Row(
                    children: [
                      Expanded(flex: 11, child: copy),
                      const SizedBox(width: 56),
                      const Expanded(flex: 9, child: PhoneMockup()),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
