import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/common.dart';

/// Page anchors the nav can scroll to.
enum NavTarget { top, features, howItWorks, pricing, download }

const navLinks = <(String, NavTarget)>[
  ('Features', NavTarget.features),
  ('How it works', NavTarget.howItWorks),
  ('Pricing', NavTarget.pricing),
];

/// Sticky, blurred top bar. Collapses links into a menu button on mobile.
class SiteHeader extends StatelessWidget {
  const SiteHeader({super.key, required this.onNavigate, required this.onMenu});

  static const height = 68.0;

  final ValueChanged<NavTarget> onNavigate;
  final VoidCallback onMenu;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < Breakpoints.mobile;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          height: height,
          decoration: BoxDecoration(
            color: AppColors.bg.withValues(alpha: 0.8),
            border: const Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: ContentWidth(
            child: Row(
              children: [
                InkWell(
                  onTap: () => onNavigate(NavTarget.top),
                  child: const Logo(),
                ),
                const Spacer(),
                if (isMobile)
                  IconButton(
                    tooltip: 'Open menu',
                    onPressed: onMenu,
                    icon: const Icon(Icons.menu, color: AppColors.text),
                  )
                else ...[
                  for (final (label, target) in navLinks)
                    Padding(
                      padding: const EdgeInsets.only(right: 28),
                      child: _NavLink(
                        label: label,
                        onTap: () => onNavigate(target),
                      ),
                    ),
                  AppButton(
                    label: 'Get the app',
                    small: true,
                    onPressed: () => onNavigate(NavTarget.download),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.label,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: _hover ? AppColors.text : AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}

/// Slide-in menu used on narrow screens.
class MobileMenu extends StatelessWidget {
  const MobileMenu({super.key, required this.onNavigate});

  final ValueChanged<NavTarget> onNavigate;

  @override
  Widget build(BuildContext context) {
    void go(NavTarget t) {
      Navigator.of(context).pop();
      onNavigate(t);
    }

    return Drawer(
      backgroundColor: AppColors.bg,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Align(alignment: Alignment.centerLeft, child: Logo(height: 30)),
              const SizedBox(height: 24),
              for (final (label, target) in navLinks)
                Container(
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: AppColors.border)),
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      label,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        color: AppColors.text,
                      ),
                    ),
                    onTap: () => go(target),
                  ),
                ),
              const SizedBox(height: 20),
              AppButton(
                label: 'Get the app',
                onPressed: () => go(NavTarget.download),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
