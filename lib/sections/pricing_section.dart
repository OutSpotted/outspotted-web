import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/common.dart';

class Plan {
  const Plan({
    required this.title,
    required this.monthly,
    required this.yearly,
    required this.features,
    this.featured = false,
  });

  final String title;
  final String monthly;
  final String yearly;
  final List<String> features;
  final bool featured;
}

// Mirrors assets/data/packages.json in the app. Update both together.
const plans = [
  Plan(
    title: 'Basic Explorer',
    monthly: 'R70',
    yearly: 'R700',
    features: [
      'Discover nearby spots',
      'Upload 5 photos per day',
      'Standard notifications',
      'Community access',
    ],
  ),
  Plan(
    title: 'Night Owl',
    monthly: 'R150',
    yearly: 'R1,500',
    featured: true,
    features: [
      'Discover nearby spots',
      'Unlimited photo uploads',
      'Priority event notifications',
      'Advanced filters and search',
      'Exclusive event access',
    ],
  ),
  Plan(
    title: 'VIP Access',
    monthly: 'R200',
    yearly: 'R2,000',
    features: [
      'Everything in Night Owl',
      'Personal concierge',
      'Priority customer support',
    ],
  ),
];

class PricingSection extends StatefulWidget {
  const PricingSection({super.key});

  @override
  State<PricingSection> createState() => _PricingSectionState();
}

class _PricingSectionState extends State<PricingSection> {
  bool _yearly = false;

  @override
  Widget build(BuildContext context) {
    final stacked = MediaQuery.sizeOf(context).width < Breakpoints.tablet;

    final cards = [
      for (final p in plans) _PlanCard(plan: p, yearly: _yearly),
    ];

    return Section(
      child: Column(
        children: [
          SectionHeading(
            eyebrow: 'Pricing',
            title: 'Unlock the full experience',
            subtitle:
                'Start with 14 days of VIP access for free. '
                'Cancel anytime. No hidden fees.',
            trailing: FittedBox(
              fit: BoxFit.scaleDown,
              child: _BillingToggle(
                yearly: _yearly,
                onChanged: (v) => setState(() => _yearly = v),
              ),
            ),
          ),
          if (stacked)
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                children: [
                  for (final c in cards)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 28),
                      child: c,
                    ),
                ],
              ),
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < cards.length; i++) ...[
                  if (i > 0) const SizedBox(width: 20),
                  Expanded(child: cards[i]),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _BillingToggle extends StatelessWidget {
  const _BillingToggle({required this.yearly, required this.onChanged});

  final bool yearly;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget option(String label, bool value, {String? badge}) {
      final active = yearly == value;
      return Semantics(
        button: true,
        selected: active,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: () => onChanged(value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            decoration: BoxDecoration(
              color: active ? AppColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: active ? Colors.white : AppColors.textMuted,
                  ),
                ),
                if (badge != null) ...[
                  const SizedBox(width: 6),
                  Text(
                    badge,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: active ? const Color(0xFFD9F7D8) : AppColors.green,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          option('Monthly', false),
          option('Yearly', true, badge: '2 months free'),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({required this.plan, required this.yearly});

  final Plan plan;
  final bool yearly;

  @override
  Widget build(BuildContext context) {
    final card = HoverCard(
      highlighted: plan.featured,
      padding: const EdgeInsets.fromLTRB(28, 32, 28, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            plan.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 8),
          Text.rich(
            TextSpan(
              text: yearly ? plan.yearly : plan.monthly,
              style: const TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.8,
                color: AppColors.text,
              ),
              children: [
                TextSpan(
                  text: yearly ? ' /year' : ' /month',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          for (final f in plan.features)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 3),
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary.withValues(alpha: 0.2),
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 11,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      f,
                      style: const TextStyle(
                        fontSize: 15,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );

    if (!plan.featured) return card;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        card,
        Positioned(
          top: -13,
          left: 28,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              'MOST POPULAR',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
