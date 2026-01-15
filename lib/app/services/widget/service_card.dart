import 'package:dri0_app/app/theme/app_theme.dart';
import 'package:flutter/material.dart';

class GlossyServiceCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final void Function()? onTap;

  const GlossyServiceCard({
    required this.title,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              Colors.white.withOpacity(.18),
              Colors.white.withOpacity(.05),
            ],
          ),
          border: Border.all(color: AppColors.gold.withOpacity(.7)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 26),
            const SizedBox(height: 6),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.white),
            ),
          ],
        ),
      ),
    );
  }
}
