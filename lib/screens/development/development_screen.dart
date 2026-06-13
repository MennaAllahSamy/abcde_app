import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/glass_card.dart';

class DevelopmentScreen extends StatefulWidget {
  const DevelopmentScreen({super.key});

  @override
  State<DevelopmentScreen> createState() => _DevelopmentScreenState();
}

class _DevelopmentScreenState extends State<DevelopmentScreen> {
  String _area = 'Patient Services';
  final _textController = TextEditingController();

  static const _areas = [
    'Patient Services', 'Facilities & Cleanliness',
    'Staff & Communication', 'Waiting Time',
    'Mobile App & Technology', 'Other',
  ];

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final suggestions = context.watch<AppProvider>().suggestions;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Development'),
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
            // Intro
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.infoLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.info.withOpacity(0.2)),
              ),
              child: const Row(
                children: [
                  Text('💡', style: TextStyle(fontSize: 28)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Share your suggestions and opinions to help us improve the hospital.',
                      style: TextStyle(fontSize: 13, color: AppColors.textPrimary, height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Form
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Area of suggestion',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: _area,
                    decoration: const InputDecoration(),
                    items: _areas.map((a) => DropdownMenuItem(value: a, child: Text(a))).toList(),
                    onChanged: (v) => setState(() => _area = v ?? _area),
                  ),
                  const SizedBox(height: 16),
                  const Text('Your suggestion',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _textController,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      hintText: 'Type your suggestion here…',
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_textController.text.trim().isEmpty) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Suggestion submitted! Thank you 🙏'),
                            backgroundColor: AppColors.success,
                          ),
                        );
                        _textController.clear();
                      },
                      child: const Text('Submit Suggestion'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            const Text('POPULAR SUGGESTIONS',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                    color: AppColors.textHint, letterSpacing: 1.2)),
            const SizedBox(height: 12),

            ...suggestions.map((s) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AppCard(
                child: Row(
                  children: [
                    // Upvote
                    Column(
                      children: [
                        const Icon(Icons.arrow_drop_up_rounded, color: AppColors.primary, size: 24),
                        Text('${s.votes}',
                            style: const TextStyle(fontWeight: FontWeight.w700,
                                fontSize: 14, color: AppColors.primary)),
                      ],
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.text,
                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                          const SizedBox(height: 3),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.infoLight,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(s.category,
                                style: const TextStyle(fontSize: 10, color: AppColors.info,
                                    fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
