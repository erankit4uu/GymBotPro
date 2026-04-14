import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/di/injector_container.dart';
import '../../../../core/routes/app_route.dart';
import '../../../../core/theme/app_colors.dart';


class GymBotSplashScreen extends StatefulWidget {
  const GymBotSplashScreen({super.key});

  @override
  State<GymBotSplashScreen> createState() => _GymBotSplashScreenState();
}

class _GymBotSplashScreenState extends State<GymBotSplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000), // smooth, long animation
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.5, curve: Curves.easeIn)),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.3, 0.8, curve: Curves.elasticOut)),
    );

    _controller.forward();

    // Navigate away after animation finishes + small delay
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 500), () {
          _navigateToNext();
        });
      }
    });
  }

  void _navigateToNext() {
    if (!mounted) return;
    final user = sl<FirebaseAuth>().currentUser;
    if (user != null) {
      context.go(AppRouter.home);
    } else {
      context.go(AppRouter.login);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GymBotColors.background,
      body: Stack(
        children: [
          // 1. Animated Background Image (Generated asset)
          FadeInImage(
            placeholder: const AssetImage('assets/images/pro_bg.png'), // Need a placeholder
            image: const AssetImage('assets/images/splash.png'),
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
            fadeInDuration: const Duration(milliseconds: 3000),
          ),

          // 2. Center Logo & Text with Staggered Animation
          Container(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Opacity(
                  opacity: _opacityAnimation.value,
                  child: Transform.scale(
                    scale: _scaleAnimation.value,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Glassmorphism effect around the icon
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white.withOpacity(0.2),
                                  border: Border.all(color: Colors.white.withOpacity(0.5)),
                                ),
                                child: const Icon(
                                  Icons.fitness_center_rounded,
                                  size: 20,
                                  color: GymBotColors.textPrimary,
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                "GYMBOT PRO",
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w900,
                                  color: GymBotColors.textSecondary,
                                  letterSpacing: 4,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 50,)
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}