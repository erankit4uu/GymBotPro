import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class HistoryEntry extends Equatable {
  final String id;
  final String workoutName;
  final String level;      // beginner, intermediate, advanced
  final String category;   // gym, home, outdoor
  final DateTime completedAt;
  final int totalMinutes;
  final int exerciseCount; // Number of exercises completed

  const HistoryEntry({
    required this.id,
    required this.workoutName,
    required this.level,
    required this.category,
    required this.completedAt,
    required this.totalMinutes,
    required this.exerciseCount,
  });

  factory HistoryEntry.fromFirestore(Map<String, dynamic> json, String docId) {
    return HistoryEntry(
      id: docId,
      workoutName: json['workoutName'] ?? '',
      level: json['level'] ?? 'beginner',
      category: json['category'] ?? 'home',
      // Handling Firestore Timestamp conversion
      completedAt: (json['completedAt'] as Timestamp).toDate(),
      totalMinutes: json['totalMinutes'] ?? 0,
      exerciseCount: json['exerciseCount'] ?? 0,
    );
  }
  Map<String, dynamic> toFirestore() {
    return {
      'workoutName': workoutName,
      'level': level,
      'category': category,
      'completedAt': FieldValue.serverTimestamp(),
      'totalMinutes': totalMinutes,
      'exerciseCount': exerciseCount,
    };
  }

  @override
  List<Object?> get props => [id, workoutName, level, category, completedAt, totalMinutes, exerciseCount];
}