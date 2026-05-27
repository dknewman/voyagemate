import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/gradient_panel.dart';
import '../../../core/widgets/primary_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  static const _slides = [
    _OnboardingSlide(
      icon: Icons.sailing_rounded,
      title: 'Your voyage, beautifully arranged',
      body: 'See every port, meal, reservation, and onboard moment in one calm companion.',
    ),
    _OnboardingSlide(
      icon: Icons.water_rounded,
      title: 'Discover refined experiences',
      body: 'Search shipboard activities, save favorites, and plan days with less friction.',
    ),
    _OnboardingSlide(
      icon: Icons.room_service_rounded,
      title: 'Dine, unwind, and arrive prepared',
      body: 'Review dining details, guest preferences, and the essentials before sailing.',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: AppBackground(
        padding: const EdgeInsets.all(AppTokens.spacing20),
        child: Column(
          children: [
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'VoyageMate',
                style: theme.textTheme.headlineMedium,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _slides.length,
                onPageChanged: (index) => setState(() => _page = index),
                itemBuilder: (context, index) => _OnboardingPage(slide: _slides[index]),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _slides.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: _page == index ? 28 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: _page == index ? AppTokens.champagne : AppTokens.ocean.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: _page == _slides.length - 1 ? 'Get Started' : 'Continue',
              onPressed: () {
                if (_page == _slides.length - 1) {
                  context.go('/home');
                } else {
                  _controller.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({required this.slide});

  final _OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GradientPanel(
          colors: const [AppTokens.deepNavy, AppTokens.ocean, AppTokens.lagoon],
          child: AspectRatio(
            aspectRatio: 1,
            child: Stack(
              children: [
                Positioned(
                  top: 20,
                  right: 8,
                  child: Icon(
                    Icons.auto_awesome_rounded,
                    color: Colors.white.withOpacity(0.26),
                    size: 72,
                  ),
                ),
                Align(
                  alignment: Alignment.center,
                  child: Container(
                    width: 132,
                    height: 132,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.14),
                      border: Border.all(color: Colors.white.withOpacity(0.24)),
                    ),
                    child: Icon(slide.icon, color: Colors.white, size: 68),
                  ),
                ),
                const Positioned(
                  left: 8,
                  bottom: 24,
                  right: 8,
                  child: _WaveMark(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 36),
        Text(
          slide.title,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineLarge,
        ),
        const SizedBox(height: 14),
        Text(
          slide.body,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
      ],
    );
  }
}

class _WaveMark extends StatelessWidget {
  const _WaveMark();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        5,
        (index) => Expanded(
          child: Container(
            height: index.isEven ? 3 : 5,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(index.isEven ? 0.34 : 0.58),
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;
}
