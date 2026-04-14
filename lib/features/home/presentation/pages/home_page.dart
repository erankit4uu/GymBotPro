import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_bot/core/routes/app_route.dart';
import 'package:gym_bot/features/home/domain/entities/workout.dart';
import 'package:gym_bot/features/home/presentation/widget/train_anywhere_section.dart';
import '../../../../core/di/injector_container.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/workout_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<WorkoutBloc>()..add(LoadWorkouts(collection: 'workouts')),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        floatingActionButton: FloatingActionButton(
          backgroundColor: GymBotColors.primary,
          onPressed: () {},
          child: const Icon(Icons.add, color: GymBotColors.textPrimary),
        ),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            "GYMBOT PRO",
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2),
          ),
          actions: [
            IconButton(
              icon: const CircleAvatar(
                backgroundColor: GymBotColors.primary,
                child: Icon(Icons.person, color: GymBotColors.textPrimary, size: 20),
              ),
              onPressed: () => {context.go(AppRouter.profile)},
            ),
            const SizedBox(width: 16),
          ],
        ),
        body: BlocBuilder<WorkoutBloc, WorkoutState>(
          builder: (context, state) {
            if (state is WorkoutLoading) {
              return const Center(child: CircularProgressIndicator(color: Colors.white));
            } else if (state is WorkoutLoaded) {
              return _buildDashboardContent(state.workouts);
            } else if (state is WorkoutError) {
              return Center(child: Text(state.message, style: const TextStyle(color: Colors.redAccent)));
            }
            return const Center(child: Text("Start your journey today!", style: TextStyle(color: Colors.white)));
          },
        ),
      ));
  }

  Widget _buildWelcomeHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Hello, Champion!",
          style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [Shadow(blurRadius: 12, color: Colors.black45)]
          ),
        ),
        const Text(
          "Ready to push your limits today?",
          style: TextStyle(fontSize: 16, color: Colors.white70),
        ),
      ],
    );
  }

  Widget _buildQuickStats() {
    return Row(
      children: [
        _buildStatCard("Calories", "450", Icons.local_fire_department),
        const SizedBox(width: 15),
        _buildStatCard("Time", "45m", Icons.timer),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Expanded(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.3)),
            ),
            child: Column(
              children: [
                Icon(icon, color: GymBotColors.primary, size: 30),
                const SizedBox(height: 10),
                Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                Text(label, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWorkoutList(WorkoutState state) {
    if (state is WorkoutLoading) {
      return const Center(child: CircularProgressIndicator(color: GymBotColors.primary));
    }

    if (state is WorkoutLoaded) {
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 5,
        itemBuilder: (context, index) {
          final workout = state.workouts[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.85),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(15),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: GymBotColors.secondary, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.fitness_center, color: GymBotColors.textPrimary),
              ),
              title: Text(workout.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("${workout.duration} mins • Intermediate"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          );
        },
      );
    }

    return const Center(child: Text("No workouts scheduled.", style: TextStyle(color: Colors.white)));
  }

  Widget _buildDashboardContent(List<Workout> workouts) {
   return Stack(
      children: [
        // 1. World-Class Background
        Image.asset(
          'assets/images/splash.png',
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),

        // 2. Subtle Darken Overlay
        Container(color: Colors.black.withOpacity(0.15)),

        // 3. Content
        SafeArea(
          child: BlocBuilder<WorkoutBloc, WorkoutState>(
            builder: (context, state) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    _buildWelcomeHeader(),
                    const SizedBox(height: 30),
                    _buildQuickStats(),
                    const SizedBox(height: 30),
                    const TrainAnywhereSection(),
                    const SizedBox(height: 30),
                    const Text(
                      "Today's Routine",
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [Shadow(blurRadius: 10, color: Colors.black26)]
                      ),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Recent Activity", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                        TextButton(
                          onPressed: () => context.go(AppRouter.history),
                          child: const Text("See All", style: TextStyle(color: GymBotColors.primary)),
                        ),
                      ],
                    ),
                    _buildWorkoutList(state),

                    // const SizedBox(height: 15),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

}
