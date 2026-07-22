import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/course_progress_card.dart';
import '../widgets/discover_card.dart';
import '../widgets/friends_activity_card.dart';
import '../widgets/hero_banner_card.dart';
import '../widgets/mood_card.dart';
import '../widgets/section_header.dart';
import '../widgets/tono_header.dart';
import '../widgets/weekly_challenge_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const TonoHeader(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                children: [
                  const HeroBannerCard(),
                  const SizedBox(height: 28),

                  SectionHeader(title: '¿Cuál es tu feeling hoy?', onActionTap: () {}),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 132,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: moodItems.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, index) => MoodCard(item: moodItems[index]),
                    ),
                  ),
                  const SizedBox(height: 28),

                  SectionHeader(title: 'Continúa tu práctica', onActionTap: () {}),
                  const SizedBox(height: 14),
                  const CourseProgressCard(
                    tag: 'CURSO',
                    title: 'Flauta para principiantes',
                    subtitle: 'Lección 4 de 12',
                    progress: 0.35,
                  ),
                  const SizedBox(height: 28),

                  SectionHeader(title: 'Descubre algo nuevo', onActionTap: () {}),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 170,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: discoverItems.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 14),
                      itemBuilder: (context, index) => DiscoverCard(item: discoverItems[index]),
                    ),
                  ),
                  const SizedBox(height: 28),

                  SectionHeader(title: '¿Qué hacen tus amigos?', onActionTap: () {}),
                  const SizedBox(height: 14),
                  const FriendsActivityCard(
                    friendName: 'Valentina R.',
                    action: 'Compartió su práctica',
                    time: '2 h',
                    postTitle: 'Nueva práctica\nde guitarra',
                    likes: 24,
                    comments: 6,
                  ),
                  const SizedBox(height: 28),

                  Text('Reto semanal', style: AppTheme.heading(size: 19)),
                  const SizedBox(height: 14),
                  const WeeklyChallengeCard(
                    title: 'Practica 5 días esta semana',
                    subtitle: '¡Tú puedes lograrlo!',
                    progress: 0.6,
                    progressLabel: '3 / 5 días',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: TonoBottomNavBar(
        currentIndex: _navIndex,
        onTap: (index) => setState(() => _navIndex = index),
      ),
    );
  }
}
