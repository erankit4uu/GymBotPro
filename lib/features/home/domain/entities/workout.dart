import 'package:equatable/equatable.dart';

class Workout extends Equatable {
  final String id;
  final String name;
  final String level;
  final String category;
  final int duration;
  final List<Exercise> exercises;

  const Workout({
    required this.id,
    required this.name,
    required this.level,
    required this.category,
    required this.duration,
    required this.exercises,
  });

  @override
  List<Object?> get props => [id, name, level, category, duration, exercises];
}

class Exercise extends Equatable {
  final String name;
  final int? reps;
  final int? sets;
  final int? rest;
  final int? duration;

  const Exercise({required this.name, this.reps, this.sets, this.rest, this.duration});

  factory Exercise.fromFirestore(Map<String, dynamic> json) {
    return Exercise(
      name: json['name'] ?? 'Unknown',
      reps: json['reps'],
      sets: json['sets'],
      rest: json['rest'],
      duration: json['duration'],
    );
  }

  @override
  List<Object?> get props => [name, reps, sets, rest, duration];
}