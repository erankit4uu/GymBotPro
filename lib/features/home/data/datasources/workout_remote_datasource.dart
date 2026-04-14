import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/workout_model.dart';

abstract class WorkoutRemoteDataSource {
  Future<List<WorkoutModel>> getWorkoutsPaginated({
    required String collection,
    String? level,
    DocumentSnapshot? lastDoc,
    int limit = 10,
  });
}

class WorkoutRemoteDataSourceImpl implements WorkoutRemoteDataSource {
  final FirebaseFirestore firestore;

  WorkoutRemoteDataSourceImpl({required this.firestore});

  @override
  Future<List<WorkoutModel>> getWorkoutsPaginated({
    required String collection,
    String? level,
    DocumentSnapshot? lastDoc,
    int limit = 10,
  }) async {
    // 1. Point to the specific collection (gym_workouts, home_workouts, etc.)
    Query query = firestore
        .collection(collection)
        .where('isActive', isEqualTo: true)
        .orderBy('createdAt', descending: true);

    // 2. Apply Level Filter (Beginner/Intermediate/Advanced)
    if (level != null && level.isNotEmpty) {
      query = query.where('level', isEqualTo: level.toLowerCase());
    }

    // 3. Apply Pagination
    if (lastDoc != null) {
      query = query.startAfterDocument(lastDoc);
    }

    // 4. Apply Limit
    query = query.limit(limit);

    final snapshot = await query.get();

    return snapshot.docs.map((doc) {
      return WorkoutModel.fromFirestore(
        doc.data() as Map<String, dynamic>,
        doc.id,
        doc, // Pass the doc snapshot back to the model for the next page
      );
    }).toList();
  }
}
