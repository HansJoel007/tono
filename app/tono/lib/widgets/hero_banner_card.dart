import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class HeroBannerCard extends StatelessWidget {
  const HeroBannerCard({
    super.key,
    this.eyebrow = 'HERO DEL DÍA',
    this.title = 'Canciones\nque se sienten\ncomo hogar',
    this.subtitle = 'Música que te abraza, te inspira y te acompaña.',
    this.buttonLabel = 'Escuchar ahora',
    this.dotsCount = 4,
    this.activeDot = 0,
    this.onPlayTap,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final String buttonLabel;
  final int dotsCount;
  final int activeDot;
  final VoidCallback? onPlayTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: Container(
        height: 360,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.heroGradientStart, AppColors.heroGradientEnd],
          ),
        ),
        child: Stack(
          children: [
            // TODO: reemplaza este bloque por la ilustración/imagen real del héroe.
            Positioned(
              right: -30,
              bottom: -10,
              child: Container(
                width: 230,
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(
                  Icons.image_outlined,
                  size: 44,
                  color: Colors.white70,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        eyebrow,
                        style: const TextStyle(
                          color: AppColors.brandDark,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        title,
                        style: AppTheme.heading(size: 27, color: AppColors.brandDark),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: 210,
                        child: Text(
                          subtitle,
                          style: TextStyle(
                            color: AppColors.brandDark.withOpacity(0.75),
                            fontSize: 14,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _PlayButton(label: buttonLabel, onTap: onPlayTap),
                      const SizedBox(height: 16),
                      _Dots(count: dotsCount, activeIndex: activeDot),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlayButton extends StatelessWidget {
  const _PlayButton({required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.accentAmber,
      borderRadius: BorderRadius.circular(30),
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.play_arrow_rounded, color: AppColors.brandDark, size: 20),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.brandDark,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.activeIndex});

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(count, (index) {
        final bool active = index == activeIndex;
        return Container(
          margin: const EdgeInsets.only(right: 6),
          width: active ? 18 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: active
                ? AppColors.brandDark
                : AppColors.brandDark.withOpacity(0.25),
            borderRadius: BorderRadius.circular(3),
          ),
        );
      }),
    );
  }
}
