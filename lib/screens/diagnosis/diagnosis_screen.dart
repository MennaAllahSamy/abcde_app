import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_colors.dart';
import '../../widgets/glass_card.dart';

class DiagnosisScreen extends StatelessWidget {
  const DiagnosisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Diagnosis'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.go('/main'),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Main diagnosis card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.primary, Color(0xFF1565C0)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Current diagnosis',
                      style: TextStyle(color: Colors.white60, fontSize: 11, letterSpacing: 1)),
                  const SizedBox(height: 6),
                  const Text('Acute Coronary Syndrome',
                      style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  const Text('Cardiology · Dr. Amira Fouad · Admitted Jun 11, 2026',
                      style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // What this means
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('WHAT THIS MEANS',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                          color: AppColors.textHint, letterSpacing: 1.2)),
                  const SizedBox(height: 10),
                  const Text(
                    "Your heart's blood supply was briefly reduced by a narrowed coronary artery. "
                    "A catheterization reopened the artery and restored normal blood flow. "
                    "You are now being monitored while you recover — your vital signs are stable and improving.",
                    style: TextStyle(fontSize: 14, height: 1.6, color: AppColors.textPrimary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const Text('EXPLORE',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                    color: AppColors.textHint, letterSpacing: 1.2)),
            const SizedBox(height: 12),

            _ExploreCard(
              emoji: '💊',
              title: 'Treatment Plan',
              subtitle: 'Medications & daily goals',
              onTap: () => context.go('/main/treatment'),
            ),
            const SizedBox(height: 10),
            _ExploreCard(
              emoji: '📄',
              title: 'Test Results & Reports',
              subtitle: 'Lab, ECG & imaging',
              onTap: () => context.go('/main/reports'),
            ),
            const SizedBox(height: 10),
            _ExploreCard(
              emoji: '🤖',
              title: 'Ask the AI Advisor',
              subtitle: 'Understand your condition in plain language',
              onTap: () => context.go('/main?tab=2'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _ExploreCard extends StatelessWidget {
  final String emoji, title, subtitle;
  final VoidCallback onTap;

  const _ExploreCard({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 46, height: 46,
            decoration: BoxDecoration(
              color: AppColors.infoLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: Text(emoji, style: const TextStyle(fontSize: 22))),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                Text(subtitle, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: AppColors.textHint),
        ],
      ),
    );
  }
}
