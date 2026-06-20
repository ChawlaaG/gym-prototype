import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:gym_prototype/src/services/mock_data_service.dart';
import 'package:gym_prototype/src/theme/app_theme.dart';
import 'package:lucide_icons/lucide_icons.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('LEADERBOARD', style: Theme.of(context).textTheme.titleLarge),
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.logOut),
            onPressed: () {
               // Demo logout handled by main nav usually, but simple here
            },
          )
        ],
      ),
      body: Consumer<MockDataService>(
        builder: (context, data, _) {
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: data.leaderboard.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final user = data.leaderboard[index];
              final isMe = user.id == 'u3'; // Hardcoded check for demo
              
              return Container(
                decoration: BoxDecoration(
                  color: isMe ? AppTheme.primaryAccent.withOpacity(0.1) : AppTheme.cardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: isMe ? Border.all(color: AppTheme.primaryAccent) : null,
                ),
                child: ListTile(
                  leading: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '#${user.rank}',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: user.rank == 1 ? const Color(0xFFFFD700) : (isMe ? AppTheme.primaryAccent : Colors.grey),
                          fontSize: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      CircleAvatar(backgroundImage: NetworkImage(user.avatarUrl)),
                    ],
                  ),
                  title: Text(
                    user.name + (isMe ? ' (YOU)' : ''),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isMe ? AppTheme.primaryAccent : Colors.white,
                    ),
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${user.points} PTS',
                      style: const TextStyle(
                        color: AppTheme.primaryAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
