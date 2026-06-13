import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/models.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/glass_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final patient = p.patient;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.go('/main'),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Edit Profile', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Avatar
            Center(
              child: Column(
                children: [
                  Container(
                    width: 80, height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 16),
                      ],
                    ),
                    child: const Center(child: Text('👤', style: TextStyle(fontSize: 40))),
                  ),
                  const SizedBox(height: 12),
                  Text(patient.name,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text('Patient ID: ${patient.id}',
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.errorLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(patient.diagnosis,
                        style: const TextStyle(color: AppColors.error,
                            fontSize: 12, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            AppCard(
              child: Column(
                children: [
                  _InfoRow(label: 'Age', value: '${patient.age}'),
                  const Divider(),
                  _InfoRow(label: 'Gender', value: patient.gender),
                  const Divider(),
                  _InfoRow(label: 'Room', value: '${patient.room} · Ward ${patient.ward}'),
                  const Divider(),
                  _InfoRow(label: 'Attending Physician', value: patient.attendingPhysician),
                  const Divider(),
                  _InfoRow(label: 'Admission Date', value: 'Jun 11, 2026'),
                  const Divider(),
                  _InfoRow(label: 'Expected Discharge', value: 'Jun 16, 2026'),
                  const Divider(),
                  _InfoRow(label: 'Emergency Contact',
                      value: '${patient.emergencyContact}  ${patient.emergencyPhone}'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Language
            AppCard(
              child: Row(
                children: [
                  const Text('🌐', style: TextStyle(fontSize: 22)),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('App Language', style: TextStyle(fontWeight: FontWeight.w600)),
                        Text('English', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.go('/onboarding'),
                    child: const Text('Change'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            OutlinedButton(
              onPressed: () {
                p.logout();
                context.go('/login');
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: const BorderSide(color: AppColors.error),
              ),
              child: const Text('Log Out'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label, value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 140,
            child: Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          ),
          Expanded(
            child: Text(value,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }
}
