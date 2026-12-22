import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

class _OnboardingPage {
  const _OnboardingPage(this.lead, this.accent, this.tint);

  final String lead;
  final String accent;
  final Color tint;
}

const _pages = [
  _OnboardingPage('Blind buy with', 'Confidence', Color(0xFF3B2A0B)),
  _OnboardingPage('Build your', 'Nose Profile', Color(0xFF5C3D10)),
  _OnboardingPage('Curated drops,', 'Rare finds', Color(0xFF4A4034)),
];

const _body = "Discover fragrances through notes, accords & DNA — not just hype. "
    "Our algorithm knows what you'll love before you do.";

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_index < _pages.length - 1) {
      _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    } else {
      Navigator.pushReplacementNamed(context, Routes.signIn);
    }
  }

  @override
  Widget build(BuildContext context) {
    final page = _pages[_index];
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: _pages.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (_, i) => _Backdrop(tint: _pages[i].tint),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
              decoration: BoxDecoration(
                color: const Color(0xE61A1A1A),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                border: Border.all(color: AppColors.divider),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(page.lead, style: AppText.serif(26, weight: FontWeight.w400)),
                  Text(page.accent, style: AppText.serif(32, color: AppColors.primary)),
                  const SizedBox(height: 12),
                  Text(_body, style: AppText.serif(17, height: 1.3)),
                  const SizedBox(height: 20),
                  Center(child: _Dots(count: _pages.length, index: _index)),
                  const SizedBox(height: 20),
                  PrimaryButton(label: 'Next', onPressed: _next),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Backdrop extends StatelessWidget {
  const _Backdrop({required this.tint});

  final Color tint;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [tint, Colors.black],
        ),
      ),
      child: const Align(
        alignment: Alignment(0, -0.4),
        child: PerfumeIcon(size: 200, color: Color(0x55FFFFFF)),
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: i == index ? 20 : 8,
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(
              color: i == index ? AppColors.primary : Colors.white70,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
      ],
    );
  }
}
