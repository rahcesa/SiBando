import 'package:flutter/material.dart';
import '../models/disaster_model.dart';
import '../theme/app_colors.dart';

class DisasterCard extends StatelessWidget {
  final DisasterModel disaster;
  final VoidCallback onDetailTap;

  const DisasterCard({
    super.key,
    required this.disaster,
    required this.onDetailTap,
  });

  Color getStatusColor(String status) {
    if (status.contains('Darurat')) return AppColors.danger;
    if (status.contains('penanganan')) return AppColors.warning;
    return AppColors.success;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              disaster.image,
              width: 76,
              height: 76,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  disaster.title,
                  style: const TextStyle(
                    color: AppColors.primaryBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  disaster.location,
                  style: const TextStyle(
                    color: AppColors.primaryBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  disaster.time,
                  style: const TextStyle(
                    color: AppColors.primaryBlue,
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  disaster.status,
                  style: TextStyle(
                    color: getStatusColor(disaster.status),
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          Column(
            children: [
              Image.asset(disaster.icon, width: 42, height: 42),

              const SizedBox(height: 16),

              GestureDetector(
                onTap: onDetailTap,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.buttonBlue,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Lihat detail',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
