import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:gym_prototype/src/models/models.dart';
import 'package:gym_prototype/src/services/mock_data_service.dart';
import 'package:gym_prototype/src/theme/app_theme.dart';
import 'package:gym_prototype/src/widgets/neon_button.dart';

class ClassDetailsScreen extends StatelessWidget {
  final GymClass gymClass;

  const ClassDetailsScreen({super.key, required this.gymClass});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Hero Image Background
          Positioned.fill(
            child: Hero(
              tag: 'class-${gymClass.id}',
              child: Image.network(
                gymClass.imageUrl,
                fit: BoxFit.cover,
                color: Colors.black.withOpacity(0.6),
                colorBlendMode: BlendMode.darken,
              ),
            ),
          ),
          
          // Back Button
          Positioned(
            top: 40,
            left: 16,
            child: CircleAvatar(
              backgroundColor: Colors.black54,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => context.pop(),
              ),
            ),
          ),

          // Content
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black, Colors.black.withOpacity(0)],
                  stops: const [0.6, 1.0],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(gymClass.title.toUpperCase(),
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 40)),
                  const SizedBox(height: 8),
                  Text('with ${gymClass.instructor} • ${gymClass.time}',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppTheme.primaryAccent)),
                   const SizedBox(height: 16),
                  const Text(
                    'Experience high-intensity training designed to push your limits. This class combines strength, cardio, and mobility work for a full-body burn. Suitable for all fitness levels.',
                    style: TextStyle(color: Colors.white70, fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: Consumer<MockDataService>(
                      builder: (context, data, _) {
                        return NeonButton(
                          text: gymClass.isBooked ? 'ALREADY BOOKED' : 'BOOK SESSION NOW',
                          onPressed: gymClass.isBooked ? () {} : () async {
                              await data.bookClass(gymClass.id);
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                   const SnackBar(content: Text('CLASS BOOKED!'), backgroundColor: AppTheme.primaryAccent)
                                );
                                context.pop();
                              }
                          },
                          isLoading: false,
                        );
                      }
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
