import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/glass_card.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reports = context.watch<AppProvider>().healthReports;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.go('/main'),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFE9EFF7),
                borderRadius: BorderRadius.circular(10),
              ),
              child: TabBar(
                controller: _tabs,
                indicator: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                unselectedLabelColor: AppColors.textSecondary,
                dividerColor: Colors.transparent,
                labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                tabs: const [Tab(text: '🫀  Health'), Tab(text: '💳  Financial')],
              ),
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: TabBarView(
          controller: _tabs,
          children: [
            // ── Health tab ──────────────────────────────────────────────────
            ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text('Dr. Amira Fouad · Cardiology',
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                const SizedBox(height: 16),
                ...reports.map((r) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: AppCard(
                    child: Row(
                      children: [
                        Container(
                          width: 48, height: 48,
                          decoration: BoxDecoration(
                            color: AppColors.infoLight,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(child: Text(r.icon, style: const TextStyle(fontSize: 24))),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(r.title,
                                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                              const SizedBox(height: 2),
                              Text('${r.source} · ${r.date}',
                                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                            ],
                          ),
                        ),
                        Container(
                          width: 36, height: 36,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.download_outlined,
                              color: AppColors.primary, size: 18),
                        ),
                      ],
                    ),
                  ),
                )),
              ],
            ),

            // ── Financial tab ───────────────────────────────────────────────
            ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text('Current Visit — Bill Summary',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                const SizedBox(height: 14),
                AppCard(
                  child: Column(
                    children: [
                      _BillRow('Admission & room (CCU)', 'EGP 4,200'),
                      _BillRow('Catheterization procedure', 'EGP 18,500'),
                      _BillRow('Laboratory & imaging', 'EGP 2,150'),
                      _BillRow('Medication', 'EGP 980'),
                      const Divider(),
                      _BillRow('Insurance coverage', '− EGP 19,800',
                          valueColor: AppColors.success),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Text('Amount due',
                              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                          const Spacer(),
                          const Text('EGP 6,030',
                              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16,
                                  color: AppColors.primary)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          child: const Text('Pay Now'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text('STATEMENTS & INVOICES',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                        color: AppColors.textHint, letterSpacing: 1.2)),
                const SizedBox(height: 12),
                _StatementRow(icon: '🧾', title: 'Itemized Invoice — Current Visit',
                    subtitle: 'Issued today'),
                const SizedBox(height: 10),
                _StatementRow(icon: '🛡️', title: 'Insurance Claim Statement',
                    subtitle: 'Approved · 77% covered'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BillRow extends StatelessWidget {
  final String label, value;
  final Color? valueColor;

  const _BillRow(this.label, this.value, {this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontSize: 13))),
          Text(value, style: TextStyle(
              fontSize: 13, fontWeight: FontWeight.w600,
              color: valueColor ?? AppColors.textPrimary)),
        ],
      ),
    );
  }
}

class _StatementRow extends StatelessWidget {
  final String icon, title, subtitle;
  const _StatementRow({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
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
