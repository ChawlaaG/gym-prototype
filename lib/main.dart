import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:gym_prototype/src/services/mock_data_service.dart';
import 'package:gym_prototype/src/theme/app_theme.dart';
import 'package:gym_prototype/src/router.dart';

void main() {
  runApp(const GymApp());
}

class GymApp extends StatelessWidget {
  const GymApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MockDataService(),
      child: MaterialApp.router(
        title: 'Cyber Gym',
        theme: AppTheme.darkTheme,
        routerConfig: router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
