import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/models.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/glass_card.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final alerts = context.watch<AppProvider>().alerts;
    final actions = alerts.where((a) => a.type == AlertType.action).toList();
    final reminders = alerts.where((a) => a.type == AlertType.reminder).toList();
    final updates = alerts.where((a) => a.type == AlertType.update).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alerts'),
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
            if (actions.isNotEmpty) ...[
              const _SectionLabel(label: 'NEEDS YOUR ACTION'),
              ...actions.map((a) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _AlertCard(alert: a),
              )),
              const SizedBox(height: 12),
            ],
            if (reminders.isNotEmpty) ...[
              const _SectionLabel(label: 'MEDICATION REMINDERS'),
              ...reminders.map((a) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _AlertCard(alert: a),
              )),
              const SizedBox(height: 12),
            ],
            if (updates.isNotEmpty) ...[
              const _SectionLabel(label: 'UPDATES'),
              ...updates.map((a) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _AlertCard(alert: a),
              )),
            ],
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(label,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
              color: AppColors.textHint, letterSpacing: 1.2)),
    );
  }
}

class _AlertCard extends StatelessWidget {
  final AppAlert alert;
  const _AlertCard({required this.alert});

  Color get _borderColor {
    switch (alert.type) {
      case AlertType.action: return AppColors.warning.withOpacity(0.4);
      case AlertType.reminder: return AppColors.success.withOpacity(0.3);
      case AlertType.update: return const Color(0xFFE9EFF7);
    }
  }

  Color get _iconBg {
    switch (alert.type) {
      case AlertType.action: return AppColors.warningLight;
      case AlertType.reminder: return AppColors.successLight;
      case AlertType.update: return AppColors.infoLight;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      border: Border.all(color: _borderColor),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(color: _iconBg, borderRadius: BorderRadius.circular(11)),
            child: Center(child: Text(alert.icon, style: const TextStyle(fontSize: 20))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(alert.title,
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                    ),
                    Text(alert.time,
                        style: const TextStyle(color: AppColors.textHint, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 3),
                Text(alert.subtitle,
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                if (alert.actionLabel != null) ...[
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 32,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${alert.actionLabel} — done!')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        textStyle: const TextStyle(fontSize: 12),
                      ),
                      child: Text(alert.actionLabel!),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
