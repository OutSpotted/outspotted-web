import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';
import '../widgets/common.dart';
import 'header.dart';

class DownloadSection extends StatelessWidget {
  const DownloadSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < Breakpoints.mobile;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.bgAlt,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            radius: 0.9,
            colors: [
              AppColors.primary.withValues(alpha: 0.28),
              AppColors.primary.withValues(alpha: 0),
            ],
          ),
        ),
        padding: EdgeInsets.symmetric(vertical: isMobile ? 72 : 96),
        child: ContentWidth(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                children: [
                  SvgPicture.asset(
                    'assets/images/logo-mark.svg',
                    width: 96,
                    excludeFromSemantics: true,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Your next night out starts here',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: isMobile ? 28 : 40,
                      fontWeight: FontWeight.w700,
                      height: 1.15,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Download OutSpotted to find the best spots to chill or dance.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 17, color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 28),
                  const Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 14,
                    runSpacing: 14,
                    children: [
                      _StoreButton(
                        icon: Icons.apple,
                        caption: 'Download on the',
                        store: 'App Store',
                      ),
                      _StoreButton(
                        icon: Icons.shop,
                        caption: 'Get it on',
                        store: 'Google Play',
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'OutSpotted is for adults 18 and older. Please drink responsibly.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StoreButton extends StatefulWidget {
  const _StoreButton({
    required this.icon,
    required this.caption,
    required this.store,
  });

  final IconData icon;
  final String caption;
  final String store;

  @override
  State<_StoreButton> createState() => _StoreButtonState();
}

class _StoreButtonState extends State<_StoreButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '${widget.caption} ${widget.store}',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          // TODO: open the real store listing once the app is published.
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${widget.store} link coming soon.')),
            );
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.fromLTRB(18, 10, 22, 10),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _hover
                    ? AppColors.primary
                    : Colors.white.withValues(alpha: 0.25),
              ),
            ),
            child: ExcludeSemantics(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(widget.icon, color: Colors.white, size: 28),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.caption,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textMuted,
                        ),
                      ),
                      Text(
                        widget.store,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key, required this.onNavigate});

  final ValueChanged<NavTarget> onNavigate;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < Breakpoints.mobile;

    final links = Wrap(
      spacing: 24,
      children: [
        for (final (label, target) in const [
          ('Features', NavTarget.features),
          ('Pricing', NavTarget.pricing),
          ('Download', NavTarget.download),
        ])
          InkWell(
            onTap: () => onNavigate(target),
            child: Text(
              label,
              style: const TextStyle(fontSize: 14, color: AppColors.textMuted),
            ),
          ),
      ],
    );

    final copyright = Text(
      '© ${DateTime.now().year} OutSpotted. All rights reserved.',
      style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: ContentWidth(
        child: isMobile
            ? Column(
                children: [
                  const Logo(height: 28),
                  const SizedBox(height: 20),
                  links,
                  const SizedBox(height: 20),
                  copyright,
                ],
              )
            : Row(
                children: [
                  const Logo(height: 28),
                  Expanded(child: Center(child: links)),
                  Flexible(child: copyright),
                ],
              ),
      ),
    );
  }
}
