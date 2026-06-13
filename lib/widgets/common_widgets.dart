import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_colors.dart';

// ── Vital Chip ────────────────────────────────────────────────────────────────
class VitalChip extends StatelessWidget {
  final VitalSign vital;

  const VitalChip({super.key, required this.vital});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.35)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(vital.icon, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 4),
          Text(
            vital.value,
            style: const TextStyle(
              color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700,
            ),
          ),
          if (vital.unit.isNotEmpty)
            Text(
              vital.unit,
              style: const TextStyle(color: Colors.white70, fontSize: 10),
            ),
          const SizedBox(height: 2),
          Text(
            vital.label,
            style: const TextStyle(color: Colors.white60, fontSize: 9),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// ── Section Header ────────────────────────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const Spacer(),
        if (actionLabel != null)
          GestureDetector(
            onTap: onAction,
            child: Text(
              actionLabel!,
              style: const TextStyle(
                color: AppColors.secondary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}

// ── Star Rating ────────────────────────────────────────────────────────────────
class StarRatingWidget extends StatefulWidget {
  final double rating;
  final double size;
  final bool interactive;
  final ValueChanged<double>? onChanged;

  const StarRatingWidget({
    super.key,
    this.rating = 0,
    this.size = 24,
    this.interactive = false,
    this.onChanged,
  });

  @override
  State<StarRatingWidget> createState() => _StarRatingWidgetState();
}

class _StarRatingWidgetState extends State<StarRatingWidget> {
  double _current = 0;

  @override
  void initState() {
    super.initState();
    _current = widget.rating;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final filled = i < (widget.interactive ? _current : widget.rating);
        return GestureDetector(
          onTap: widget.interactive
              ? () {
                  setState(() => _current = i + 1);
                  widget.onChanged?.call(i + 1);
                }
              : null,
          child: Icon(
            filled ? Icons.star_rounded : Icons.star_outline_rounded,
            color: filled ? const Color(0xFFF59E0B) : const Color(0xFFD1D5DB),
            size: widget.size,
          ),
        );
      }),
    );
  }
}

// ── Doctor Avatar ─────────────────────────────────────────────────────────────
class DoctorAvatar extends StatelessWidget {
  final String initials;
  final double size;
  final Color? color;

  const DoctorAvatar({
    super.key,
    required this.initials,
    this.size = 40,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color ?? AppColors.primaryLight,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.34,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

// ── Status Badge ──────────────────────────────────────────────────────────────
class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;

  const StatusBadge({
    super.key,
    required this.label,
    required this.color,
    required this.textColor,
  });

  factory StatusBadge.active() => const StatusBadge(
        label: 'Active',
        color: AppColors.successLight,
        textColor: AppColors.success,
      );

  factory StatusBadge.completed() => const StatusBadge(
        label: 'Completed',
        color: Color(0xFFF3F4F6),
        textColor: AppColors.textSecondary,
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(color: textColor, fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }
}

// ── Language Selector Button ──────────────────────────────────────────────────
class LanguageButton extends StatelessWidget {
  final Language language;
  final bool selected;
  final VoidCallback onTap;

  const LanguageButton({
    super.key,
    required this.language,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? AppColors.primary : const Color(0xFFE5E7EB),
            width: 1.5,
          ),
          boxShadow: selected
              ? [BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 3))]
              : null,
        ),
        child: Row(
          children: [
            Text(language.flag, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 12),
            Text(
              language.label,
              style: TextStyle(
                color: selected ? Colors.white : AppColors.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            if (selected)
              const Icon(Icons.check_circle, color: Colors.white, size: 18),
          ],
        ),
      ),
    );
  }
}

// ── Progress Bar ─────────────────────────────────────────────────────────────
class AppProgressBar extends StatelessWidget {
  final double value; // 0.0 – 1.0
  final Color? color;
  final double height;

  const AppProgressBar({
    super.key,
    required this.value,
    this.color,
    this.height = 8,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0),
        minHeight: height,
        backgroundColor: const Color(0xFFE9EFF7),
        color: color ?? AppColors.primary,
      ),
    );
  }
}
