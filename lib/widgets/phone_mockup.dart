import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'common.dart';

/// Illustrative phone showing the app's map, vibe chips and a "Happening Now" card.
class PhoneMockup extends StatelessWidget {
  const PhoneMockup({super.key});

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 290),
          child: AspectRatio(
            aspectRatio: 9 / 18.5,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF050509),
                borderRadius: BorderRadius.circular(44),
                border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 80,
                    offset: const Offset(0, 40),
                  ),
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.25),
                    blurRadius: 120,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(34),
                child: const _Screen(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Screen extends StatelessWidget {
  const _Screen();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;
        final h = c.maxHeight;
        return Stack(
          children: [
            // Map background
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFEEF0F6), Color(0xFFE3E6EF)],
                  ),
                ),
              ),
            ),
            Positioned(
              left: w * 0.7 - w * 0.36,
              top: h * 0.3 - w * 0.36,
              child: Container(
                width: w * 0.72,
                height: w * 0.72,
                decoration: const BoxDecoration(
                  color: Color(0xFFD7DBF5),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            _road(top: h * 0.38, angle: -0.21, thickness: 10, w: w),
            _road(top: h * 0.62, angle: 0.1, thickness: 7, w: w),
            Positioned(
              left: w * 0.58,
              top: -h * 0.1,
              child: Transform.rotate(
                angle: 0.14,
                child: Container(width: 9, height: h * 1.2, color: Colors.white),
              ),
            ),

            // Pins
            _pin(w * 0.22, h * 0.26),
            _pin(w * 0.70, h * 0.33),
            _pin(w * 0.52, h * 0.21),
            _pin(w * 0.42, h * 0.47, hot: true),

            // Search bar
            Positioned(
              top: 30,
              left: 14,
              right: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Text(
                  'Search spots or events...',
                  style: TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
                ),
              ),
            ),

            // Vibe chips
            Positioned(
              top: 76,
              left: 14,
              right: 0,
              child: ClipRect(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  child: Row(
                    children: [
                      _chip('all vibes', active: true),
                      _chip('chill'),
                      _chip('dance'),
                      _chip('jazzy'),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom sheet
            const Positioned(left: 0, right: 0, bottom: 0, child: _Sheet()),
          ],
        );
      },
    );
  }

  Widget _road({
    required double top,
    required double angle,
    required double thickness,
    required double w,
  }) {
    return Positioned(
      top: top,
      left: -w * 0.1,
      child: Transform.rotate(
        angle: angle,
        child: Container(width: w * 1.2, height: thickness, color: Colors.white),
      ),
    );
  }

  Widget _pin(double left, double top, {bool hot = false}) {
    final color = hot ? AppColors.orange : AppColors.primary;
    return Positioned(
      left: left - 15,
      top: top - 15,
      child: Container(
        decoration: hot
            ? BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.orange.withValues(alpha: 0.2),
              )
            : null,
        padding: EdgeInsets.all(hot ? 4 : 0),
        child: Icon(Icons.location_on, size: 30, color: color),
      ),
    );
  }

  Widget _chip(String label, {bool active = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: active ? AppColors.secondary : Colors.white,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: active ? Colors.white : const Color(0xFF374151),
        ),
      ),
    );
  }
}

class _Sheet extends StatelessWidget {
  const _Sheet();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFD1D5DB),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              LiveDot(),
              SizedBox(width: 6),
              Text(
                'Happening Now',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F2937),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primary,
                      AppColors.secondary,
                      AppColors.orange,
                    ],
                    stops: [0, 0.6, 1],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'The Chill Tavern',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text.rich(
                      TextSpan(
                        text: 'Live jazz · 0.8 km · ',
                        children: [
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Icon(
                              Icons.star,
                              size: 11,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                          TextSpan(text: ' 4.7'),
                        ],
                      ),
                      style: TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        'exclusive',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
