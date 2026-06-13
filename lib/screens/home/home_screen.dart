import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/glass_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final patient = p.patient;
    final vitals = p.vitals;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // ── App Bar ───────────────────────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Row(
                    children: [
                      Container(
                        width: 38, height: 38,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(child: Text('🏥', style: TextStyle(fontSize: 18))),
                      ),
                      const SizedBox(width: 10),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Alamein Hospital',
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: AppColors.textPrimary)),
                          Text('Powered by AIU',
                              style: TextStyle(fontSize: 10, color: AppColors.textHint)),
                        ],
                      ),
                      const Spacer(),
                      // Language
                      GestureDetector(
                        onTap: () {},
                        child: const Text('🌐', style: TextStyle(fontSize: 22)),
                      ),
                      const SizedBox(width: 12),
                      // Notifications
                      GestureDetector(
                        onTap: () => context.go('/main/alerts'),
                        child: Stack(
                          children: [
                            const Icon(Icons.notifications_outlined, color: AppColors.textPrimary, size: 26),
                            Positioned(
                              right: 0, top: 0,
                              child: Container(
                                width: 8, height: 8,
                                decoration: const BoxDecoration(
                                  color: AppColors.error, shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Profile
                      GestureDetector(
                        onTap: () => context.go('/main/profile'),
                        child: const CircleAvatar(
                          radius: 16,
                          backgroundColor: AppColors.primaryLight,
                          child: Text('👤', style: TextStyle(fontSize: 14)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── Patient Hero Card ─────────────────────────────────────────
              SliverToBoxAdapter(
                child: Container(
                  margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.primary, Color(0xFF1565C0), Color(0xFF0284C7)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.35),
                        blurRadius: 16, offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Good morning 👋',
                                  style: TextStyle(color: Colors.white70, fontSize: 12)),
                              Text(patient.name,
                                  style: const TextStyle(color: Colors.white, fontSize: 18,
                                      fontWeight: FontWeight.w800)),
                              const SizedBox(height: 4),
                              Text(
                                '${patient.age} yrs · ${patient.gender} · Room ${patient.room} · Ward ${patient.ward}',
                                style: const TextStyle(color: Colors.white60, fontSize: 11),
                              ),
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(patient.diagnosis,
                                    style: const TextStyle(color: Colors.white, fontSize: 11,
                                        fontWeight: FontWeight.w600)),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Container(
                            width: 56, height: 56,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white30, width: 1.5),
                            ),
                            child: const Center(child: Text('👤', style: TextStyle(fontSize: 28))),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Care Journey pill
                      GestureDetector(
                        onTap: () => context.go('/main/care-journey'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white24),
                          ),
                          child: Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Care Journey',
                                      style: TextStyle(color: Colors.white70, fontSize: 10)),
                                  Text(
                                    'Stage ${patient.careJourneyStage} of ${patient.careJourneyTotal} · Recovery & Monitoring',
                                    style: const TextStyle(color: Colors.white,
                                        fontSize: 12, fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text('View',
                                    style: TextStyle(color: AppColors.primary,
                                        fontSize: 11, fontWeight: FontWeight.w700)),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _AdmitInfo(label: 'Admitted', value: 'Jun 11, 2026'),
                          Container(width: 1, height: 32, color: Colors.white.withOpacity(0.2),
                              margin: const EdgeInsets.symmetric(horizontal: 16)),
                          _AdmitInfo(label: 'Est. Discharge', value: 'Jun 16, 2026'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // ── Vitals ────────────────────────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('VITAL READINGS',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                              color: AppColors.textHint, letterSpacing: 1.2)),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 96,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: vitals.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (_, i) => Container(
                            width: 80,
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                    color: AppColors.primary.withOpacity(0.2),
                                    blurRadius: 6, offset: const Offset(0, 2)),
                              ],
                            ),
 child: FittedBox(
  fit: BoxFit.scaleDown,
  child: Column(
    mainAxisSize: MainAxisSize.min, 
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(vitals[i].icon, style: const TextStyle(fontSize: 18)),
      const SizedBox(height: 2),
      Text(vitals[i].value,
          style: const TextStyle(color: Colors.white,
              fontSize: 13, fontWeight: FontWeight.w700)),
      if (vitals[i].unit.isNotEmpty)
        Text(vitals[i].unit,
            style: const TextStyle(color: Colors.white60, fontSize: 9)),
      Text(vitals[i].label,
          style: const TextStyle(color: Colors.white54, fontSize: 8),
          textAlign: TextAlign.center, maxLines: 1,
          overflow: TextOverflow.ellipsis),
    ],
  ),
),               ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── My Health Quick Actions ───────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('MY HEALTH',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                              color: AppColors.textHint, letterSpacing: 1.2)),
                      const SizedBox(height: 14),
                      GridView.count(
                        crossAxisCount: 3,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1,
                        children: [
                          _QuickAction(emoji: '🎬', label: 'Entertainment',
                              onTap: () {}, color: const Color(0xFFF0F7FF)),
                          _QuickAction(emoji: '🚨', label: 'Alert',
                              onTap: () => _showEmergencyAlert(context),
                              color: const Color(0xFFFFF0F0)),
                          _QuickAction(emoji: '🩺', label: 'Diagnosis',
                              onTap: () => context.go('/main/diagnosis'),
                              color: const Color(0xFFF0FFF4)),
                          _QuickAction(emoji: '⭐', label: 'Feedback',
                              onTap: () => context.go('/main/feedback'),
                              color: const Color(0xFFFFFBEB)),
                          _QuickAction(emoji: '💡', label: 'Development',
                              onTap: () => context.go('/main/development'),
                              color: const Color(0xFFF5F0FF)),
                          _QuickAction(emoji: '📋', label: 'Treatment',
                              onTap: () => context.go('/main/treatment'),
                              color: const Color(0xFFEFF6FF)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          ),
        ),
      ),
    );
  }

  void _showEmergencyAlert(BuildContext context) {
    context.read<AppProvider>().sendEmergencyAlert();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🚨', style: TextStyle(fontSize: 48)),
            const SizedBox(height: 12),
            const Text('Alert Sent!',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.error)),
            const SizedBox(height: 8),
            const Text('A nurse will arrive shortly',
                style: TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Dismiss'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdmitInfo extends StatelessWidget {
  final String label, value;
  const _AdmitInfo({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(color: Colors.white60, fontSize: 10)),
      Text(value, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
    ],
  );
}

class _QuickAction extends StatelessWidget {
  final String emoji, label;
  final VoidCallback onTap;
  final Color color;

  const _QuickAction({required this.emoji, required this.label, required this.onTap, required this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 26)),
            const SizedBox(height: 6),
            Text(label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
          ],
        ),
      ),
  );
  }}