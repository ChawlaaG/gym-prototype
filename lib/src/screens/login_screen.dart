import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:gym_prototype/src/services/mock_data_service.dart';
import 'package:gym_prototype/src/widgets/neon_button.dart';
import 'package:gym_prototype/src/theme/app_theme.dart';
import 'dart:math';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
        duration: const Duration(milliseconds: 500), vsync: this);
    _shakeAnimation = Tween<double>(begin: 0.0, end: 10.0)
        .chain(CurveTween(curve: Curves.elasticIn))
        .animate(_shakeController);
        
    _shakeController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _shakeController.reset();
      }
    });
  }

  @override
  void dispose() {
    _shakeController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      final authService = context.read<MockDataService>();
      await authService.login(_emailController.text, _passwordController.text);
      if (mounted) {
        context.go('/home');
      }
    } else {
      _shakeController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image with Overlay
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1571902943202-507ec2618e8f?q=80&w=1000&auto=format&fit=crop',
              fit: BoxFit.cover,
              color: Colors.black.withOpacity(0.7),
              colorBlendMode: BlendMode.darken,
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: AnimatedBuilder(
                animation: _shakeAnimation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(sin(_shakeController.value * pi * 8) * 10, 0),
                    child: child,
                  );
                },
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                       const Icon(Icons.fitness_center, color: AppTheme.primaryAccent, size: 64),
                       const SizedBox(height: 20),
                      Text(
                        'CYBER GYM',
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: AppTheme.primaryAccent,
                            letterSpacing: 3,
                            shadows: [
                                 Shadow(
                                    color: AppTheme.primaryAccent.withOpacity(0.8),
                                    blurRadius: 15,
                                 )
                            ]
                        ),
                      ),
                      const SizedBox(height: 40),
                      TextFormField(
                        controller: _emailController,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: 'EMAIL',
                          filled: true,
                          fillColor: Color(0xFF1E1E1E),
                          labelStyle: TextStyle(color: Colors.grey),
                          enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
                          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: AppTheme.primaryAccent)),
                          errorStyle: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                        ),
                        validator: (value) {
                          if (value == null || !value.contains('@')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _passwordController,
                        style: const TextStyle(color: Colors.white),
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'PASSWORD',
                          filled: true,
                          fillColor: Color(0xFF1E1E1E),
                          labelStyle: TextStyle(color: Colors.grey),
                           enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
                          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: AppTheme.primaryAccent)),
                          errorStyle: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                        ),
                        validator: (value) {
                          if (value == null || value.length < 6) {
                            return 'Password must be 6+ chars';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 32),
                      Consumer<MockDataService>(
                        builder: (context, auth, _) {
                          return SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: NeonButton(
                              text: 'ENTER THE ARENA',
                              onPressed: _handleLogin,
                              isLoading: auth.isLoading,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
