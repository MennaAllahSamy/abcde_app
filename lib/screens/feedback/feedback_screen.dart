import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/glass_card.dart';

class FeedbackScreen extends StatelessWidget {
  const FeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rate & Feedback'),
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
            // Overall
            AppCard(
              child: Column(
                children: [
                  const Text('Overall Stay Rating',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 16),
                  StarRatingWidget(
                    rating: p.overallRating,
                    size: 40,
                    interactive: true,
                    onChanged: (r) => p.setOverallRating(r),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    p.overallRating == 0 ? 'Tap to rate' : '${p.overallRating.toInt()} / 5',
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text('RATE BY VISIT STAGE',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                    color: AppColors.textHint, letterSpacing: 1.2)),
            const SizedBox(height: 12),

            ...p.stageRatings.entries.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AppCard(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(e.key,
                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                          if (e.value > 0)
                            Text('${e.value.toInt()} / 5',
                                style: const TextStyle(color: AppColors.warning, fontSize: 12)),
                        ],
                      ),
                    ),
                    StarRatingWidget(
                      rating: e.value,
                      size: 24,
                      interactive: true,
                      onChanged: (r) => p.setStageRating(e.key, r),
                    ),
                  ],
                ),
              ),
            )),

            const SizedBox(height: 16),

            // Text area
            const Text('Comments (optional)',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 8),
            TextField(
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Share your experience…',
              ),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Thank you for your feedback! 🙏'),
                        backgroundColor: AppColors.success),
                  );
                  Future.delayed(const Duration(seconds: 1), () {
                    if (context.mounted) context.go('/main');
                  });
                },
                child: const Text('Submit Feedback'),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
