import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gym_bot/features/auth/presentation/pages/profile_page.dart';
import 'package:gym_bot/features/auth/presentation/pages/splash_screen.dart';
import 'package:gym_bot/features/history/presentation/pages/history_page.dart';
import 'package:gym_bot/features/home/presentation/pages/active_workouts.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/home/domain/entities/workout.dart';
import '../../features/home/presentation/bloc/workout_bloc.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/home/presentation/pages/workout_list_page.dart';
import '../di/injector_container.dart';

class AppRouter {
  static const String login = '/login';
  static const String register = '/register';
  static const String splash = '/';
  static const String home = '/home';
  static const String activeWorkout = 'active-workout';
  static const String history = '/history';
  static const String profile = '/profile';

  static final router = GoRouter(
    initialLocation: splash,
    // Listen to Firebase Auth changes to trigger redirects
    refreshListenable: GoRouterRefreshStream(sl<FirebaseAuth>().authStateChanges()),

    routes: [
      GoRoute(
        path: splash,
        builder: (context, state) => const GymBotSplashScreen(),
      ),
      GoRoute(
        path: login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: register,
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: home,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/workouts/:collection',
        builder: (context, state) {
          final collection = state.pathParameters['collection']!;
          return BlocProvider(
            create: (context) => sl<WorkoutBloc>()..add(LoadWorkouts(collection: collection)),
            child: WorkoutListPage(collection: collection),
          );
        },
      ),
      GoRoute(
        name: activeWorkout,
        path: '/active-workout',
        builder: (context, state) {
          return ActiveWorkoutPage(workout: state.extra as Workout);
        },
      ),
      GoRoute(
        name: history,
        path: '/history',
        builder: (context, state) {
          return HistoryPage();
        },
      ),
      GoRoute(
        name: profile,
        path: '/profile',
        builder: (context, state) {
          return ProfilePage();
        },
      ),
    ],
  );
}

// Helper class to convert Stream to Listenable for GoRouter
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
