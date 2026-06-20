import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:confetti/confetti.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_prototype/src/widgets/skeleton_card.dart';
import 'package:gym_prototype/src/services/mock_data_service.dart';
import 'package:gym_prototype/src/theme/app_theme.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CLASS SCHEDULE', style: Theme.of(context).textTheme.titleLarge),
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
      ),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Consumer<MockDataService>(
            builder: (context, data, _) {
              if (data.isLoading) {
                 return CustomScrollView(
                   slivers: [
                     const SliverAppBar(
                       backgroundColor: Colors.transparent,
                       title: Text('CLASS SCHEDULE'),
                       floating: true,
                       snap: true,
                     ),
                     SliverPadding(
                        padding: const EdgeInsets.all(16),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) => const Padding(
                              padding: EdgeInsets.only(bottom: 16.0),
                              child: SkeletonCard(height: 140),
                            ),
                            childCount: 5,
                          ),
                        ),
                     ),
                   ],
                 );
              }
              
              return CustomScrollView(
                slivers: [
                   SliverAppBar(
                     title: Text('CLASS SCHEDULE', style: Theme.of(context).textTheme.titleLarge),
                     backgroundColor: AppTheme.background,
                     floating: true,
                     pinned: true,
                     expandedHeight: 100,
                     flexibleSpace: FlexibleSpaceBar(
                       background: Container(color: AppTheme.background),
                     ),
                   ),
                   SliverPadding(
                     padding: const EdgeInsets.all(16),
                     sliver: SliverList(
                       delegate: SliverChildBuilderDelegate(
                         (context, index) {
                            final gymClass = data.classes[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: GestureDetector(
                                onTap: () => context.go('/book/details', extra: gymClass),
                                child: Hero(
                                  tag: 'class-${gymClass.id}',
                                  child: Container(
                                    height: 140,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      image: DecorationImage(
                                        image: NetworkImage(gymClass.imageUrl),
                                        fit: BoxFit.cover,
                                        colorFilter: const ColorFilter.mode(Colors.black54, BlendMode.darken),
                                      ),
                                    ),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Text(gymClass.time,
                                                      style: const TextStyle(color: AppTheme.primaryAccent, fontWeight: FontWeight.bold)),
                                                  Text(gymClass.title.toUpperCase(),
                                                      style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 22)),
                                                  Text('with ${gymClass.instructor}',
                                                      style: const TextStyle(color: Colors.white70)),
                                                  const SizedBox(height: 4),
                                                  Row(
                                                    children: [
                                                      const Icon(LucideIcons.clock, color: Colors.white54, size: 14),
                                                      const SizedBox(width: 4),
                                                      Text(gymClass.duration, style: const TextStyle(color: Colors.white54)),
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ),
                                            ElevatedButton(
                                              onPressed: gymClass.isBooked
                                                  ? null
                                                  : () async {
                                                      final success = await data.bookClass(gymClass.id);
                                                      if (success && mounted) {
                                                        _confettiController.play();
                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                          const SnackBar(
                                                            content: Text('CLASS BOOKED SUCCESSFULLY!'),
                                                            backgroundColor: AppTheme.primaryAccent,
                                                          ),
                                                        );
                                                      }
                                                    },
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: gymClass.isBooked ? Colors.grey : AppTheme.primaryAccent,
                                                foregroundColor: Colors.black,
                                              ),
                                              child: Text(gymClass.isBooked ? 'BOOKED' : 'BOOK'),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                         },
                         childCount: data.classes.length,
                       ),
                     ),
                   ),
                ],
              );
            },
          ),
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
            colors: const [AppTheme.primaryAccent, Colors.white, Colors.black],
            createParticlePath: drawStar,
          ),
        ],
      ),
    );
  }

  Path drawStar(Size size) {
    // Method to convert degree to radians
    double degToRad(double deg) => deg * (3.1415926535897932 / 180.0);

    const numberOfPoints = 5;
    final halfWidth = size.width / 2;
    final externalRadius = halfWidth;
    // final internalRadius = halfWidth / 2.5; // Unused
    final degreesPerStep = degToRad(360 / numberOfPoints);
    // final halfDegreesPerStep = degreesPerStep / 2; // Unused
    final path = Path();
    final fullAngle = degToRad(360);
    path.moveTo(size.width, halfWidth);

    for (double step = 0; step < fullAngle; step += degreesPerStep) {
      path.lineTo(halfWidth + externalRadius * 3.1415926535897932 / 180.0, halfWidth + externalRadius * 3.1415926535897932 / 180.0); // Simple circle for now to avoid complexity imports
    }
    path.close();
    return path;
  }
}
