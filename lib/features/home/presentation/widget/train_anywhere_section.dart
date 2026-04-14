import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';

class TrainAnywhereSection extends StatelessWidget {
  const TrainAnywhereSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: TextStyle(fontSize: 22, color: Colors.black, fontWeight: FontWeight.bold), // Default style
            children: <TextSpan>[
              TextSpan(text: 'Train ', style: TextStyle(color: Colors.white)),
              TextSpan(text: 'Anywhere', style: TextStyle(color: GymBotColors.primary,)),
            ],
          ),
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            _buildCategoryCard(context, "Gym", Icons.fitness_center, "workouts"),
            const SizedBox(width: 12),
            _buildCategoryCard(context, "Home", Icons.home_rounded, "home_workouts"),
            const SizedBox(width: 12),
            _buildCategoryCard(context, "Outdoor", Icons.terrain_rounded, "outdoor_workouts"),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryCard(BuildContext context, String title, IconData icon, String collection) {
    return Expanded(
      child: GestureDetector(
        onTap: () => context.push('/workouts/$collection'),
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.3)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: GymBotColors.primary, size: 30),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}