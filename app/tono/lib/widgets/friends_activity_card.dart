import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class FriendsActivityCard extends StatelessWidget {
  const FriendsActivityCard({
    super.key,
    required this.friendName,
    required this.action,
    required this.time,
    required this.postTitle,
    required this.likes,
    required this.comments,
    this.onTap,
  });

  final String friendName;
  final String action;
  final String time;
  final String postTitle;
  final int likes;
  final int comments;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // TODO: reemplaza por la foto de perfil real del amigo.
                const CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.moodBlue,
                  child: Icon(Icons.person_rounded, color: AppColors.brandDark, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(friendName, style: AppTheme.heading(size: 14)),
                      Text(
                        action,
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5),
                      ),
                    ],
                  ),
                ),
                Text(time, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                // TODO: reemplaza por la miniatura real de la publicación.
                Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.accentDeepOrange.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.music_note_rounded, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(postTitle, style: AppTheme.heading(size: 14)),
                ),
                const SizedBox(width: 8),
                Row(
                  children: [
                    const Icon(Icons.favorite_border_rounded, size: 16, color: AppColors.textSecondary),
                    const SizedBox(width: 4),
                    Text('$likes', style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5)),
                    const SizedBox(width: 10),
                    const Icon(Icons.mode_comment_outlined, size: 16, color: AppColors.textSecondary),
                    const SizedBox(width: 4),
                    Text('$comments', style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
