import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/models.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common_widgets.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _step = 0; // 0 = language, 1–3 = slides

  final List<_Slide> _slides = const [
    _Slide(
      tag: 'ABOUT THE HOSPITAL',
      title: 'Alamein Model Hospital',
      body: 'Founded in 2002 and elevated to a Model Hospital in 2019, serving Matrouh Governorate and the North Coast.',
      stats: [
        _Stat('23,597 m²', 'Modern campus'),
        _Stat('107', 'Inpatient beds'),
        _Stat('20+', 'Specialties'),
        _Stat('AI', 'MRI & CT powered'),
      ],
      emoji: '🏥',
    ),
    _Slide(
      tag: 'INTRO',
      title: 'New Alamein City',
      body: "Egypt's flagship 4th-generation city on the Mediterranean — a smart coastal destination.",
      stats: [
        _Stat('107 km', 'West of Alexandria'),
        _Stat('48,000', 'Acres · smart city'),
      ],
      emoji: '🌅',
    ),
    _Slide(
      tag: '',
      title: 'Ready to begin?',
      body: 'Smart care for the city of the future — your health, in your hands.',
      stats: [],
      emoji: '🌟',
      isCta: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    if (_step == 0) return _buildLanguageScreen();
    return _buildSlideScreen(_slides[_step - 1]);
  }

  Widget _buildLanguageScreen() {
    final provider = context.watch<AppProvider>();
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 32),
                Row(
                  children: [
                    Container(
                      width: 44, height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Text('🏥', style: TextStyle(fontSize: 22)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Select Language',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Choose your preferred language to continue',
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
                ),
                const SizedBox(height: 32),
                ...Language.values.map((lang) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: LanguageButton(
                    language: lang,
                    selected: provider.language == lang,
                    onTap: () => provider.setLanguage(lang),
                  ),
                )),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => setState(() => _step = 1),
                    child: const Text('Continue →'),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: TextButton(
                    onPressed: () => context.go('/login'),
                    child: const Text('Skip', style: TextStyle(color: AppColors.textSecondary)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSlideScreen(_Slide slide) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, Color(0xFF1565C0), Color(0xFF0284C7)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Progress dots
                Row(
                  children: List.generate(3, (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.only(right: 6),
                    width: _step - 1 == i ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _step - 1 == i ? Colors.white : Colors.white38,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  )),
                  mainAxisAlignment: MainAxisAlignment.center,
                ),
                const Spacer(),
                if (slide.tag.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      slide.tag,
                      style: const TextStyle(color: Colors.white70, fontSize: 11, letterSpacing: 1),
                    ),
                  ),
                const SizedBox(height: 12),
                Text(
                  slide.emoji,
                  style: const TextStyle(fontSize: 56),
                ),
                const SizedBox(height: 16),
                Text(
                  slide.title,
                  style: const TextStyle(
                    color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800, height: 1.2,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  slide.body,
                  style: const TextStyle(color: Colors.white70, fontSize: 15, height: 1.6),
                ),
                if (slide.stats.isNotEmpty) ...[
                  const SizedBox(height: 28),
                  Wrap(
                    spacing: 12, runSpacing: 12,
                    children: slide.stats.map((s) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.value,
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
                          Text(s.label,
                              style: const TextStyle(color: Colors.white60, fontSize: 11)),
                        ],
                      ),
                    )).toList(),
                  ),
                ],
                const SizedBox(height: 40),
                if (slide.isCta == true) ...[
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.primary,
                      ),
                      onPressed: () => context.go('/login'),
                      child: const Text('Get Started →'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: TextButton(
                      onPressed: () => setState(() => _step = 1),
                      child: const Text('About the Hospital',
                          style: TextStyle(color: Colors.white70, fontSize: 13)),
                    ),
                  ),
                ] else
                  Row(
                    children: [
                      TextButton(
                        onPressed: () => context.go('/login'),
                        child: const Text('Skip', style: TextStyle(color: Colors.white60)),
                      ),
                      const Spacer(),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.primary,
                        ),
                        onPressed: () => setState(() => _step = _step + 1),
                        child: const Text('Next →'),
                      ),
                    ],
                  ),
                const SizedBox(height: 8),
                Center(
                  child: Text('Developed by AIU',
                      style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Slide {
  final String tag, title, body, emoji;
  final List<_Stat> stats;
  final bool isCta;

  const _Slide({
    required this.tag,
    required this.title,
    required this.body,
    required this.stats,
    required this.emoji,
    this.isCta = false,
  });
}

class _Stat {
  final String value, label;
  const _Stat(this.value, this.label);
}
