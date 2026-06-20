import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:gym_prototype/src/services/mock_data_service.dart';
import 'package:gym_prototype/src/widgets/action_card.dart';
import 'package:gym_prototype/src/widgets/skeleton_card.dart';
import 'package:gym_prototype/src/theme/app_theme.dart';

class HomeDashboard extends StatefulWidget {
  const HomeDashboard({super.key});

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: 'FWdG81K2t6I', // Gym Motivation Video
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        enableCaption: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = context.select((MockDataService s) => s.currentUser);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                   CircleAvatar(
                     radius: 24,
                     backgroundImage: NetworkImage(user?.photoUrl ?? ''),
                   ),
                   const SizedBox(width: 16),
                   Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Text(
                         'WELCOME BACK,',
                         style: Theme.of(context).textTheme.bodyMedium,
                       ),
                       Text(
                         user?.name.toUpperCase() ?? 'GUEST',
                         style: Theme.of(context).textTheme.titleLarge,
                       ),
                     ],
                   ),
                ],
              ),
              const SizedBox(height: 32),

              // Daily Workout Section
              Text('DAILY WORKOUT', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  color: Colors.black,
                  child: YoutubePlayer(
                    controller: _controller,
                    showVideoProgressIndicator: true,
                    progressIndicatorColor: AppTheme.primaryAccent,
                    progressColors: const ProgressBarColors(
                      playedColor: AppTheme.primaryAccent,
                      handleColor: AppTheme.primaryAccent,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Quick Actions
              Text('QUICK ACTIONS', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              if (context.select((MockDataService s) => s.isLoading))
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.5,
                  children: List.generate(4, (index) => const SkeletonCard(height: 100)),
                )
              else
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.5,
                  children: [
                   ActionCard(
                      icon: LucideIcons.scanLine,
                      label: 'SCAN PASS',
                      onTap: () => context.go('/access')),
                  ActionCard(
                      icon: LucideIcons.calendarCheck,
                      label: 'MY BOOKINGS',
                      onTap: () => context.go('/book')),
                  ActionCard(
                      icon: LucideIcons.trophy,
                      label: 'LEADERBOARD',
                      onTap: () => context.go('/rank')),
                  ActionCard(
                      icon: LucideIcons.bell,
                      label: 'NOTIFICATIONS',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                           const SnackBar(content: Text('No new notifications'), backgroundColor: AppTheme.cardColor),
                        );
                      }),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
