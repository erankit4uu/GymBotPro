import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/workout.dart';

class WorkoutListItem extends StatelessWidget {
  final Workout workout;
  final VoidCallback onTap;

  const WorkoutListItem({super.key, required this.workout, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: GymBotColors.primary.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // Icon Container
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  color: GymBotColors.lightAccent,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.fitness_center_rounded,
                    color: GymBotColors.textPrimary, size: 30),
              ),
              const SizedBox(width: 16),
              // Text Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      workout.name,
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: GymBotColors.textPrimary
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.access_time_rounded, size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text("${workout.duration} mins",
                            style: const TextStyle(color: Colors.grey, fontSize: 13)),
                        const SizedBox(width: 12),
                        const Icon(Icons.bolt, size: 14, color: Colors.orange),
                        const SizedBox(width: 4),
                        Text(workout.level.toUpperCase(),
                            style: const TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              ),
              // Play Button Icon
              const Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}