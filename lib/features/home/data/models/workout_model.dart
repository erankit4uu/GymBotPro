import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/workout.dart';

class WorkoutModel extends Workout {
  final DocumentSnapshot? snapshot; // Added to track Firestore position
  const WorkoutModel({
    required super.id,
    required super.duration,
    required super.name,
    required super.level,
    required super.exercises,
    required super.category, this.snapshot,

  });

  factory WorkoutModel.fromFirestore(Map<String, dynamic> json, String id, DocumentSnapshot snapshot) {
    return WorkoutModel(
      id: id,
      duration: json['duration'] ?? 0,
      category: json['category'] ?? 'General',
      name: json['name'] ?? 'Unknown',
      level: json['level'] ?? 'Beginner',
      exercises: (json['exercises'] as List<dynamic>).map((e) => Exercise.fromFirestore(e as Map<String, dynamic>)).toList(),
      snapshot: snapshot,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'id': id,
      'name': name,
      'level': level,
      'exercises': exercises,
      'duration': duration,
      'category': category,
    };
  }
}