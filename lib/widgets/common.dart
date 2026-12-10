import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';

/// Centers content and caps it at [Breakpoints.maxContent], with side gutters.
class ContentWidth extends StatelessWidget {
  const ContentWidth({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Breakpoints.maxContent),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: child,
        ),
      ),
    );
  }
}

/// Full-width page section with vertical padding and optional background.
class Section extends StatelessWidget {
  const Section({super.key, required this.child, this.alt = false});

  final Widget child;
  final bool alt;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < Breakpoints.mobile;
    return Container(
      width: double.infinity,
      decoration: alt
          ? const BoxDecoration(
              color: AppColors.bgAlt,
              border: Border.symmetric(
                horizontal: BorderSide(color: AppColors.border),
              ),
            )
          : null,
      padding: EdgeInsets.symmetric(vertical: isMobile ? 72 : 96),
      child: ContentWidth(child: child),
    );
  }
}

class Eyebrow extends StatelessWidget {
  const Eyebrow(this.text, {super.key, this.live = false});

  final String text;
  final bool live;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (live) ...[const LiveDot(), const SizedBox(width: 8)],
        Flexible(
          child: Text(
            text.toUpperCase(),
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.6,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

/// Eyebrow + title + optional subtitle, centered above a section.
class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final String eyebrow;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < Breakpoints.mobile;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Padding(
          padding: EdgeInsets.only(bottom: isMobile ? 40 : 56),
          child: Column(
            children: [
              Eyebrow(eyebrow),
              const SizedBox(height: 14),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isMobile ? 28 : 40,
                  fontWeight: FontWeight.w700,
                  height: 1.15,
                  color: AppColors.text,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 14),
                Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    height: 1.6,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
              if (trailing != null) ...[const SizedBox(height: 16), trailing!],
            ],
          ),
        ),
      ),
    );
  }
}

/// Pulsing green "live" indicator.
class LiveDot extends StatefulWidget {
  const LiveDot({super.key, this.size = 8});

  final double size;

  @override
  State<LiveDot> createState() => _LiveDotState();
}

class _LiveDotState extends State<LiveDot> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return _dot(0);
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => _dot(_controller.value),
    );
  }

  Widget _dot(double t) {
    final spread = (t / 0.7).clamp(0.0, 1.0) * 8;
    final opacity = (1 - t / 0.7).clamp(0.0, 1.0) * 0.6;
    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        color: AppColors.green,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.green.withValues(alpha: opacity),
            spreadRadius: spread,
          ),
        ],
      ),
    );
  }
}

/// Logo mark (double ring) with the "utspotted" wordmark beside it.
class Logo extends StatelessWidget {
  const Logo({super.key, this.height = 34});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'OutSpotted',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            'assets/images/logo-mark.svg',
            height: height,
            excludeFromSemantics: true,
          ),
          SizedBox(width: height * 0.08),
          ExcludeSemantics(
            child: Text(
              'utspotted',
              style: TextStyle(
                fontSize: height * 0.62,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum AppButtonStyle { primary, ghost }

class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = AppButtonStyle.primary,
    this.small = false,
  });

  final String label;
  final VoidCallback onPressed;
  final AppButtonStyle style;
  final bool small;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final primary = widget.style == AppButtonStyle.primary;
    final bg = primary
        ? (_hover ? AppColors.primaryStrong : AppColors.primary)
        : (_hover ? Colors.white.withValues(alpha: 0.06) : Colors.transparent);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 150),
        offset: Offset(0, _hover ? -0.03 : 0),
        child: Material(
          color: bg,
          shape: StadiumBorder(
            side: BorderSide(
              color: primary ? AppColors.primary : AppColors.border,
            ),
          ),
          child: InkWell(
            customBorder: const StadiumBorder(),
            onTap: widget.onPressed,
            child: Padding(
              padding: widget.small
                  ? const EdgeInsets.symmetric(horizontal: 18, vertical: 10)
                  : const EdgeInsets.symmetric(horizontal: 26, vertical: 15),
              child: Text(
                widget.label,
                style: TextStyle(
                  fontSize: widget.small ? 14 : 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Rounded dark card with a border that lights up on hover.
class HoverCard extends StatefulWidget {
  const HoverCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(28),
    this.highlighted = false,
  });

  final Widget child;
  final EdgeInsets padding;
  final bool highlighted;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final borderColor = widget.highlighted
        ? AppColors.primary
        : (_hover
              ? AppColors.primary.withValues(alpha: 0.5)
              : AppColors.border);
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.translationValues(0, _hover ? -2 : 0, 0),
        padding: widget.padding,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: borderColor),
          boxShadow: widget.highlighted
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    blurRadius: 60,
                  ),
                ]
              : null,
        ),
        child: widget.child,
      ),
    );
  }
}

/// Lays children out in [columns] equal-width columns that wrap.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.children,
    required this.columns,
    this.spacing = 20,
  });

  final List<Widget> children;
  final int columns;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final child in children) SizedBox(width: width, child: child),
          ],
        );
      },
    );
  }
}
