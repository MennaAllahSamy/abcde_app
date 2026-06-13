import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/glass_card.dart';

class RelaxScreen extends StatefulWidget {
  const RelaxScreen({super.key});

  @override
  State<RelaxScreen> createState() => _RelaxScreenState();
}

class _RelaxScreenState extends State<RelaxScreen>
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
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                child: Row(
                  children: [
                    const Text('Learn & Relax',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                    const Spacer(),
                  ],
                ),
              ),

              // Tabs
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9EFF7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TabBar(
                    controller: _tabs,
                    indicator: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelColor: Colors.white,
                    unselectedLabelColor: AppColors.textSecondary,
                    dividerColor: Colors.transparent,
                    labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                    tabs: const [Tab(text: '📚 Learn'), Tab(text: '🎵 Relax')],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Expanded(
                child: TabBarView(
                  controller: _tabs,
                  children: [
                    _LearnTab(),
                    _RelaxTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LearnTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = context.watch<AppProvider>().learnItems;

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      children: [
        ...items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: AppCard(
            child: Row(
              children: [
                Container(
                  width: 52, height: 52,
                  decoration: BoxDecoration(
                    color: AppColors.infoLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(item.emoji, style: const TextStyle(fontSize: 26)),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.title,
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                      const SizedBox(height: 3),
                      Text(item.subtitle,
                          style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  children: [
                    Container(
                      width: 36, height: 36,
                      decoration: const BoxDecoration(
                        color: AppColors.primary, shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 20),
                    ),
                    const SizedBox(height: 4),
                    Text(item.duration,
                        style: const TextStyle(fontSize: 10, color: AppColors.textHint)),
                  ],
                ),
              ],
            ),
          ),
        )),

        // Games section
        const Padding(
          padding: EdgeInsets.only(top: 8, bottom: 14),
          child: Text('GAMES',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                  color: AppColors.textHint, letterSpacing: 1.2)),
        ),
        Row(
          children: [
            _GameCard(emoji: '🧩', label: 'Puzzle'),
            const SizedBox(width: 12),
            _GameCard(emoji: '🃏', label: 'Memory'),
            const SizedBox(width: 12),
            _GameCard(emoji: '🌬️', label: 'Breathing'),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _RelaxTab extends StatelessWidget {
  final _tracks = const [
    ('🎵', 'Calm Healing Tones', '4:20'),
    ('🌊', 'Ocean Waves', '6:00'),
    ('🎹', 'Soft Piano', '5:15'),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 14),
          child: Text('MUSIC',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                  color: AppColors.textHint, letterSpacing: 1.2)),
        ),
        ..._tracks.map((t) {
          final isPlaying = provider.playingTrack == t.$2;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: AppCard(
              color: isPlaying ? AppColors.primary : null,
              child: Row(
                children: [
                  Text(t.$1, style: const TextStyle(fontSize: 24)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.$2,
                            style: TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 14,
                              color: isPlaying ? Colors.white : AppColors.textPrimary,
                            )),
                        Text(t.$3,
                            style: TextStyle(
                              fontSize: 12,
                              color: isPlaying ? Colors.white60 : AppColors.textHint,
                            )),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => provider.playTrack(t.$2),
                    child: Container(
                      width: 38, height: 38,
                      decoration: BoxDecoration(
                        color: isPlaying ? Colors.white : AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded,
                        color: isPlaying ? AppColors.primary : Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),

        // Now playing bar
        if (provider.playingTrack != null) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.primary.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                const Text('🎵', style: TextStyle(fontSize: 20)),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(provider.playingTrack!,
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                      const Text('▶ Playing',
                          style: TextStyle(color: AppColors.secondary, fontSize: 11)),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => provider.playTrack(provider.playingTrack!),
                  child: const Icon(Icons.stop_rounded, color: AppColors.primary),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 20),
      ],
    );
  }
}

class _GameCard extends StatelessWidget {
  final String emoji, label;
  const _GameCard({required this.emoji, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$label — coming soon!'),
                duration: const Duration(seconds: 1)),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 28)),
              const SizedBox(height: 6),
              Text(label,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}
