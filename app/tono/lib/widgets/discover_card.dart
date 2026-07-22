import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/app_theme.dart';

class DiscoverCard extends StatelessWidget {
  const DiscoverCard({super.key, required this.item, this.onTap});

  final DiscoverItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 150,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TODO: reemplaza por la miniatura real (Image.network / Image.asset).
            Container(
              height: 110,
              width: double.infinity,
              decoration: BoxDecoration(
                color: item.placeholderColor,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Center(
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(
                    color: AppColors.accentAmber,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.play_arrow_rounded, color: AppColors.brandDark),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item.title,
              style: AppTheme.heading(size: 13.5),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              item.subtitle,
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
