import 'package:cloud_firestore/cloud_firestore.dart';

import '../domain/entity/history_entry.dart';

class HistoryModel extends HistoryEntry {
  const HistoryModel({
    required super.id,
    required super.workoutName,
    required super.level,
    required super.category,
    required super.completedAt,
    required super.totalMinutes,
    required super.exerciseCount,
  });

  factory HistoryModel.fromFirestore(Map<String, dynamic> json, String docId) {
    return HistoryModel(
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
}