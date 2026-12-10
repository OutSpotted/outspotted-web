import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/common.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  static const _features = [
    (
      Icons.location_on,
      'Spots on a live map',
      'Browse nearby bars, clubs, taverns and lounges on a map, with '
          "what's trending around you right now.",
    ),
    (
      Icons.photo_camera,
      'Live vibe checks',
      'See recent photos uploaded by people at the spot, so you know what '
          'the crowd and energy look like tonight.',
    ),
    (
      Icons.music_note,
      'Filter by vibe',
      "Chill, wild, romantic, jazzy, luxury, party. Pick the mood you're "
          'after and only see spots that match it.',
    ),
    (
      Icons.event,
      'Events and opening times',
      'See upcoming events, weekly hours, entry fees, dress codes and music '
          'genres before you head out.',
    ),
    (
      Icons.verified_user,
      'Safety and spot ratings',
      'Every spot carries community ratings for both the experience and how '
          'safe it feels, plus written reviews.',
    ),
    (
      Icons.favorite,
      'Favourites and alerts',
      'Save the places you love and get notified about the best vibes '
          'around you as they happen.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width < Breakpoints.mobile
        ? 1
        : width < 1000
        ? 2
        : 3;

    return Section(
      child: Column(
        children: [
          const SectionHeading(
            eyebrow: 'Why OutSpotted',
            title: 'Everything you need to plan the night',
            subtitle:
                'No more guessing whether a place is dead or packed. '
                'See it for yourself.',
          ),
          ResponsiveGrid(
            columns: columns,
            children: [
              for (final (icon, title, body) in _features)
                _FeatureCard(icon: icon, title: title, body: body),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 200),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppColors.primary, size: 24),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              style: const TextStyle(
                fontSize: 15,
                height: 1.6,
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
