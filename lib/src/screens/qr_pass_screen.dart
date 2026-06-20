import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gym_prototype/src/theme/app_theme.dart';

class QrPassScreen extends StatelessWidget {
  const QrPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'ACCESS PASS',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 8),
            const Text(
              'SCAN AT TURNSTILE',
              style: TextStyle(color: Colors.grey, letterSpacing: 2),
            ),
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryAccent.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 2,
                  )
                ],
              ),
              child: Image.network(
                'https://api.qrserver.com/v1/create-qr-code/?size=250x250&data=GymAccess-User-12345',
                width: 250,
                height: 250,
              ),
            )
            .animate(onPlay: (controller) => controller.repeat(reverse: true))
            .scale(begin: const Offset(1, 1), end: const Offset(1.02, 1.02), duration: 2.seconds)
            .boxShadow(
              begin: BoxShadow(color: AppTheme.primaryAccent.withOpacity(0.2), blurRadius: 20, spreadRadius: 0),
              end: BoxShadow(color: AppTheme.primaryAccent.withOpacity(0.6), blurRadius: 30, spreadRadius: 5),
              duration: 2.seconds,
            ),
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: AppTheme.primaryAccent.withOpacity(0.1),
                border: Border.all(color: AppTheme.primaryAccent),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                   const Icon(Icons.check_circle, color: AppTheme.primaryAccent),
                   const SizedBox(width: 8),
                   Text(
                     'MEMBERSHIP ACTIVE',
                     style: Theme.of(context).textTheme.titleLarge?.copyWith(
                       color: AppTheme.primaryAccent,
                       fontSize: 18,
                     ),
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
