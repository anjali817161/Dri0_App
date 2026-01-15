import 'package:dri0_app/app/theme/app_theme.dart';
import 'package:flutter/material.dart';

class PremiumVendorCard extends StatelessWidget {
  final String name;
  final String rating;
  final String distance;

  const PremiumVendorCard({
    required this.name,
    required this.rating,
    required this.distance,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 190,
      margin: const EdgeInsets.only(right: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(.12),
            Colors.white.withOpacity(.04),
          ],
        ),
        border: Border.all(color: AppColors.gold),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.store, size: 30),
          const SizedBox(height: 10),
          Text(name,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: AppColors.white)),
          const Spacer(),
          Row(
            children: [
              const Icon(Icons.star, size: 16),
              const SizedBox(width: 4),
              Text(rating),
              const Spacer(),
              Text(distance),
            ],
          )
        ],
      ),
    );
  }
}
