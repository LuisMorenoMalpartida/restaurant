import 'package:flutter/material.dart';
import '../../../../core/constanst/app_colors.dart';

class RestaurantCard extends StatelessWidget {
  final String name;
  final String note;
  final String? photoPath;
  final double lat;
  final double lng;
  final VoidCallback? onTap;

  const RestaurantCard({
    super.key,
    required this.name,
    required this.note,
    this.photoPath,
    this.lat = 0,
    this.lng = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.08),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: ListTile(
          title: Text(
            name,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          subtitle: Text(
            note,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          trailing: Icon(Icons.chevron_right, color: AppColors.primary),
        ),
      ),
    );
  }
}
