import 'package:dri0_app/app/theme/app_theme.dart';
import 'package:flutter/material.dart';

class QuickChip extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool selected;

  const QuickChip({
    super.key,
    required this.label,
    this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: selected
                ? [
                    AppColors.gold.withOpacity(0.9),
                    AppColors.darkGold,
                  ]
                : [
                    Colors.white.withOpacity(0.18),
                    Colors.white.withOpacity(0.05),
                  ],
          ),
          border: Border.all(
            color: selected
                ? AppColors.gold
                : AppColors.gold.withOpacity(0.6),
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: selected ? Colors.black : AppColors.white,
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
    );
  }
}
