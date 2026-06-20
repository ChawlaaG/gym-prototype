import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_prototype/src/screens/booking_screen.dart';
import 'package:gym_prototype/src/screens/home_dashboard.dart';
import 'package:gym_prototype/src/screens/leaderboard_screen.dart';
import 'package:gym_prototype/src/screens/login_screen.dart';
import 'package:gym_prototype/src/screens/qr_pass_screen.dart';
import 'package:gym_prototype/src/screens/scaffold_with_nav.dart';
import 'package:gym_prototype/src/screens/class_details_screen.dart';
import 'package:gym_prototype/src/models/models.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
// final _shellNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  initialLocation: '/',
  navigatorKey: _rootNavigatorKey,
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const LoginScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return ScaffoldWithNav(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeDashboard(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/book',
              builder: (context, state) => const BookingScreen(),
              routes: [
                GoRoute(
                  path: 'details',
                  builder: (context, state) {
                    final gymClass = state.extra as GymClass;
                    return ClassDetailsScreen(gymClass: gymClass);
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/access',
              builder: (context, state) => const QrPassScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/rank',
              builder: (context, state) => const LeaderboardScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
