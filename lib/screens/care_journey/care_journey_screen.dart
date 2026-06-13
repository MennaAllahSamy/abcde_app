import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/models.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common_widgets.dart';

class CareJourneyScreen extends StatelessWidget {
  const CareJourneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final patient = provider.patient;
    final stages = provider.stages;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Care Journey'),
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
            // Visit card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Visit #${patient.id} · Cardiac pathway',
                      style: const TextStyle(color: Colors.white60, fontSize: 11)),
                  const SizedBox(height: 4),
                  Text(patient.name,
                      style: const TextStyle(color: Colors.white,
                          fontSize: 16, fontWeight: FontWeight.w700)),
                  Text('${patient.diagnosis} · Admitted Jun 11, 2026',
                      style: const TextStyle(color: Colors.white60, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Each completed stage opens a service rating. Your ratings feed the hospital\'s quality reports.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12, height: 1.5),
            ),
            const SizedBox(height: 24),

            // Stages timeline
            ...stages.asMap().entries.map((e) => _StageRow(
              stage: e.value,
              index: e.key,
              isLast: e.key == stages.length - 1,
            )),
          ],
        ),
      ),
    );
  }
}

class _StageRow extends StatelessWidget {
  final CareStage stage;
  final int index;
  final bool isLast;

  const _StageRow({required this.stage, required this.index, required this.isLast});

  @override
  Widget build(BuildContext context) {
    final isDone = stage.status == StageStatus.completed;
    final isCurrent = stage.status == StageStatus.current;
    final isUpcoming = stage.status == StageStatus.upcoming;

    Color dotColor = isDone ? AppColors.success : isCurrent ? AppColors.primary : AppColors.textHint;
    Color lineColor = isDone ? AppColors.success : const Color(0xFFE9EFF7);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline column
          SizedBox(
            width: 36,
            child: Column(
              children: [
                Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(
                    color: isDone ? AppColors.successLight : isCurrent ? AppColors.infoLight : const Color(0xFFF3F4F6),
                    shape: BoxShape.circle,
                    border: Border.all(color: dotColor, width: isCurrent ? 2 : 1.5),
                  ),
                  child: Center(
                    child: isDone
                        ? const Icon(Icons.check_rounded, color: AppColors.success, size: 16)
                        : isCurrent
                            ? Container(
                                width: 10, height: 10,
                                decoration: const BoxDecoration(
                                  color: AppColors.primary, shape: BoxShape.circle,
                                ),
                              )
                            : Text('${index + 1}',
                                style: TextStyle(fontSize: 12, color: dotColor, fontWeight: FontWeight.w600)),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(width: 2, color: lineColor),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 14),

          // Content
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isCurrent ? Colors.white : AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isCurrent ? AppColors.primary.withOpacity(0.4) : const Color(0xFFE9EFF7),
                    width: isCurrent ? 1.5 : 1,
                  ),
                  boxShadow: isCurrent
                      ? [BoxShadow(color: AppColors.primary.withOpacity(0.08), blurRadius: 8)]
                      : null,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(stage.title,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                color: isUpcoming ? AppColors.textHint : AppColors.textPrimary,
                              )),
                        ),
                        if (isCurrent)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text('Current',
                                style: TextStyle(color: Colors.white, fontSize: 10,
                                    fontWeight: FontWeight.w600)),
                          ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(stage.subtitle,
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                    if (stage.rating != null) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          StarRatingWidget(rating: stage.rating!, size: 14),
                          const SizedBox(width: 6),
                          Text('${stage.rating}',
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
                                  color: AppColors.warning)),
                        ],
                      ),
                    ],
                    if (isDone && stage.rating == null) ...[
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () => context.go('/main/feedback'),
                        child: const Text('Rate this stage →',
                            style: TextStyle(color: AppColors.secondary, fontSize: 12,
                                fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
