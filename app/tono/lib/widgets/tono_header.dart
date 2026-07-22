import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class TonoHeader extends StatelessWidget {
  const TonoHeader({
    super.key,
    this.onNotificationTap,
    this.onProfileTap,
  });

  final VoidCallback? onNotificationTap;
  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      child: Row(
        children: [
          Text('TONO', style: AppTheme.logoStyle),
          const Spacer(),
          _CircleIconButton(
            icon: Icons.notifications_none_rounded,
            onTap: onNotificationTap,
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: onProfileTap,
            // TODO: reemplaza por la foto de perfil real (backgroundImage: ...).
            child: const CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.moodPurple,
              child: Icon(Icons.person_rounded, color: AppColors.brandDark),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: const CircleBorder(),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icon, color: AppColors.brandDark, size: 22),
        ),
      ),
    );
  }
}
