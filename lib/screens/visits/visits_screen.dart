import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/models.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/glass_card.dart';

class VisitsScreen extends StatelessWidget {
  const VisitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final visits = context.watch<AppProvider>().visits;
    final active = visits.where((v) => v.status == VisitStatus.active).toList();
    final completed = visits.where((v) => v.status == VisitStatus.completed).toList();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Row(
                    children: [
                      const Text('My Visits',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                      const Spacer(),
                      ElevatedButton.icon(
                        onPressed: () => context.go('/main/appointment'),
                        icon: const Icon(Icons.add, size: 16),
                        label: const Text('Reserve', style: TextStyle(fontSize: 13)),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Active
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                  child: Row(children: [
                    Container(
                      width: 8, height: 8,
                      decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 6),
                    const Text('Active', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                  ]),
                ),
              ),

              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, i) => Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    child: _VisitCard(visit: active[i]),
                  ),
                  childCount: active.length,
                ),
              ),

              // Completed
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                  child: const Text('Completed',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13,
                          color: AppColors.textSecondary)),
                ),
              ),

              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, i) => Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    child: _VisitCard(visit: completed[i]),
                  ),
                  childCount: completed.length,
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          ),
        ),
      ),
    );
  }
}

class _VisitCard extends StatelessWidget {
  final Visit visit;
  const _VisitCard({required this.visit});

  @override
  Widget build(BuildContext context) {
    final isActive = visit.status == VisitStatus.active;

    return AppCard(
      onTap: isActive ? () => context.go('/main/treatment') : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Doctor avatar
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                  color: isActive ? AppColors.primary : const Color(0xFF6B7280),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(visit.doctorInitials,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(visit.date,
                        style: const TextStyle(color: AppColors.textHint, fontSize: 11)),
                    Text(visit.diagnosis,
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              if (isActive) StatusBadge.active() else StatusBadge.completed(),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.person_outline, size: 14, color: AppColors.textHint),
              const SizedBox(width: 4),
              Text(visit.doctor, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              const SizedBox(width: 8),
              Text('· ${visit.specialty}',
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            ],
          ),
          if (isActive && visit.currentStage != null) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: visit.currentStage! / visit.totalStages!,
                      color: AppColors.primary, backgroundColor: AppColors.infoLight,
                      minHeight: 6,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text('Stage ${visit.currentStage} of ${visit.totalStages}',
                    style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                const SizedBox(width: 6),
                const Text('in progress →',
                    style: TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.w600)),
              ],
            ),
          ],
          if (!isActive && visit.rating != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                StarRatingWidget(rating: visit.rating!, size: 14),
                const SizedBox(width: 6),
                Text('${visit.rating} / 5',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.warning)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
