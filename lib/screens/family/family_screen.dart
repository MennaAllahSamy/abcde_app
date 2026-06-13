import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/models.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/glass_card.dart';

class FamilyScreen extends StatelessWidget {
  const FamilyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final members = context.watch<AppProvider>().familyMembers;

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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Family Members',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      const Text('Manage who follows your care',
                          style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                    ],
                  ),
                ),
              ),

              // Member list
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, i) => Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: _MemberCard(member: members[i]),
                  ),
                  childCount: members.length,
                ),
              ),

              // Add buttons
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Text('➕', style: TextStyle(fontSize: 14)),
                          label: const Text('Scan QR Code'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.edit_outlined, size: 16),
                          label: const Text('Add Manually'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Privacy Controls
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('PRIVACY CONTROLS',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                              color: AppColors.textHint, letterSpacing: 1.2)),
                      const SizedBox(height: 6),
                      const Text('What family can see',
                          style: TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 14),
                      ...const [
                        _PrivacyToggle(label: 'Vital signs', icon: '❤️', enabled: true),
                        _PrivacyToggle(label: 'Medication schedule', icon: '💊', enabled: true),
                        _PrivacyToggle(label: 'Lab & test results', icon: '🔬', enabled: false),
                        _PrivacyToggle(label: 'Care journey & stages', icon: '🏥', enabled: true),
                      ],
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.infoLight,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.info_outline, color: AppColors.info, size: 16),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Privacy controls put you in charge of your own information.',
                                style: TextStyle(fontSize: 12, color: AppColors.info),
                              ),
                            ),
                          ],
                        ),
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
}

class _MemberCard extends StatelessWidget {
  final FamilyMember member;
  const _MemberCard({required this.member});

  @override
  Widget build(BuildContext context) {
    final isFull = member.accessLevel == AccessLevel.fullAccess;

    return AppCard(
      child: Row(
        children: [
          // Avatar
          DoctorAvatar(
            initials: member.initials,
            size: 48,
            color: isFull ? AppColors.primary : const Color(0xFF6B7280),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Text(member.name,
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  const SizedBox(width: 6),
                  Container(
                    width: 7, height: 7,
                    decoration: BoxDecoration(
                      color: member.isActive ? AppColors.success : AppColors.textHint,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(member.isActive ? 'Active' : 'Offline',
                      style: TextStyle(
                          fontSize: 11,
                          color: member.isActive ? AppColors.success : AppColors.textHint)),
                ]),
                const SizedBox(height: 2),
                Text(
                  '${member.relation}${member.occupation.isNotEmpty ? ' — ${member.occupation}' : ''}',
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                ),
                if (isFull)
                  const Text('Can act on patient\'s behalf',
                      style: TextStyle(color: AppColors.textHint, fontSize: 11)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: isFull ? AppColors.primaryLight.withOpacity(0.12) : AppColors.infoLight,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              isFull ? 'Full Access' : 'View Only',
              style: TextStyle(
                fontSize: 11, fontWeight: FontWeight.w600,
                color: isFull ? AppColors.primary : AppColors.info,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrivacyToggle extends StatefulWidget {
  final String label, icon;
  final bool enabled;

  const _PrivacyToggle({required this.label, required this.icon, required this.enabled});

  @override
  State<_PrivacyToggle> createState() => _PrivacyToggleState();
}

class _PrivacyToggleState extends State<_PrivacyToggle> {
  late bool _enabled;

  @override
  void initState() {
    super.initState();
    _enabled = widget.enabled;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Text(widget.icon, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(widget.label,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          ),
          Switch.adaptive(
            value: _enabled,
            onChanged: (v) => setState(() => _enabled = v),
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
