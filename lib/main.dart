import 'package:flutter/material.dart';

import 'sections/download_section.dart';
import 'sections/features_section.dart';
import 'sections/header.dart';
import 'sections/hero_section.dart';
import 'sections/how_it_works_section.dart';
import 'sections/pricing_section.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const OutSpottedSite());
}

class OutSpottedSite extends StatelessWidget {
  const OutSpottedSite({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      fontFamily: 'Montserrat',
      scaffoldBackgroundColor: AppColors.bg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
        primary: AppColors.primary,
        surface: AppColors.bg,
      ),
    );

    return MaterialApp(
      title: 'OutSpotted — Find your vibe, live.',
      debugShowCheckedModeBanner: false,
      theme: theme,
      home: const LandingPage(),
    );
  }
}

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _scroll = ScrollController();
  final _keys = {for (final t in NavTarget.values) t: GlobalKey()};

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _navigate(NavTarget target) {
    if (target == NavTarget.top) {
      _scroll.animateTo(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      return;
    }
    final ctx = _keys[target]!.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: MobileMenu(onNavigate: _navigate),
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scroll,
            child: Column(
              children: [
                const SizedBox(height: SiteHeader.height),
                HeroSection(key: _keys[NavTarget.top], onNavigate: _navigate),
                FeaturesSection(key: _keys[NavTarget.features]),
                HowItWorksSection(key: _keys[NavTarget.howItWorks]),
                PricingSection(key: _keys[NavTarget.pricing]),
                DownloadSection(key: _keys[NavTarget.download]),
                SiteFooter(onNavigate: _navigate),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SiteHeader(
              onNavigate: _navigate,
              onMenu: () => _scaffoldKey.currentState?.openEndDrawer(),
            ),
          ),
        ],
      ),
    );
  }
}
