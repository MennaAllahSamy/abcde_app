import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/models.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/glass_card.dart';

class TreatmentPlanScreen extends StatelessWidget {
  const TreatmentPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Treatment Plan'),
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
            // Doctor info
            AppCard(
              child: Row(
                children: [
                  const DoctorAvatar(initials: 'AF', size: 44),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Dr. Amira Fouad',
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                      Text('Cardiology · Updated Jun 11, 2026',
                          style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Medications
            const SectionHeader(title: 'MEDICATIONS'),
            const SizedBox(height: 12),
            ...p.medications.map((m) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _MedicationCard(med: m),
            )),
            const SizedBox(height: 24),

            // Today's Goals
            const SectionHeader(title: "TODAY'S GOALS"),
            const SizedBox(height: 12),
            ...p.goals.map((g) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _GoalCard(goal: g),
            )),
            const SizedBox(height: 24),

            // Progress
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('PROGRESS',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                          color: AppColors.textHint, letterSpacing: 1.2)),
                  const SizedBox(height: 4),
                  const Text('Medication Adherence',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                  const Text('Doses taken · last 7 days',
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  const SizedBox(height: 16),

                  // Adherence % big number
                  Row(
                    children: [
                      Text(
                        '${(p.medicationAdherence * 100).toInt()}%',
                        style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w800,
                            color: AppColors.success),
                      ),
                      const SizedBox(width: 8),
                      const Text('this week',
                          style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                    ],
                  ),

                  // Day bars
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: List.generate(7, (i) {
                      final day = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'][i];
                      final taken = i != 4; // Friday = missed in mock
                      return Column(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 400),
                            width: 28,
                            height: taken ? 48 : 16,
                            decoration: BoxDecoration(
                              color: taken ? AppColors.success : AppColors.errorLight,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(day,
                              style: const TextStyle(fontSize: 9, color: AppColors.textHint)),
                        ],
                      );
                    }),
                  ),

                  const SizedBox(height: 20),
                  const Text('Recovery Goals Progress',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  const SizedBox(height: 12),
                  ...p.recoveryProgress.entries.map((e) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(e.key,
                                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                            ),
                            Text('${(e.value * 100).toInt()}%',
                                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                                    color: AppColors.primary)),
                          ],
                        ),
                        const SizedBox(height: 5),
                        AppProgressBar(value: e.value),
                      ],
                    ),
                  )),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Upcoming
            const SectionHeader(title: 'UPCOMING'),
            const SizedBox(height: 12),
            _UpcomingRow(icon: '👩‍⚕️', title: 'Cardiology follow-up',
                subtitle: 'Dr. Amira Fouad · in 7 days'),
            const SizedBox(height: 10),
            _UpcomingRow(icon: '🫀', title: 'Echocardiogram',
                subtitle: 'Imaging dept · in 14 days'),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _MedicationCard extends StatelessWidget {
  final Medication med;
  const _MedicationCard({required this.med});

  Color get _statusColor => med.status == MedStatus.taken
      ? AppColors.success
      : med.status == MedStatus.active
          ? AppColors.primary
          : AppColors.error;

  String get _statusText => med.status == MedStatus.taken
      ? 'Taken' : med.status == MedStatus.active ? 'Active' : 'Missed';

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: med.status == MedStatus.taken ? AppColors.successLight : AppColors.infoLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(child: Text('💊', style: TextStyle(fontSize: 22))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(med.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                Text(med.schedule, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: _statusColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(_statusText,
                    style: TextStyle(color: _statusColor, fontSize: 11, fontWeight: FontWeight.w600)),
              ),
              const SizedBox(height: 4),
              Text(med.time, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final RecoveryGoal goal;
  const _GoalCard({required this.goal});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Text(goal.icon, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(goal.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                Text(goal.subtitle,
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 11)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: goal.done ? AppColors.successLight : AppColors.warningLight,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              goal.done ? 'Done ✓' : 'Pending',
              style: TextStyle(
                fontSize: 11, fontWeight: FontWeight.w600,
                color: goal.done ? AppColors.success : AppColors.warning,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UpcomingRow extends StatelessWidget {
  final String icon, title, subtitle;
  const _UpcomingRow({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              Text(subtitle, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
