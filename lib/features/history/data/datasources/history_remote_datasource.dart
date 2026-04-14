import 'package:cloud_firestore/cloud_firestore.dart';

abstract class HistoryRemoteDataSource {
  Future<List<Map<String, dynamic>>> fetchHistory(String userId);
  Future<void> saveWorkoutToHistory(String userId, Map<String, dynamic> entry);
}

class HistoryRemoteDataSourceImpl implements HistoryRemoteDataSource {
  final FirebaseFirestore firestore;
  HistoryRemoteDataSourceImpl({required this.firestore});

  @override
  Future<List<Map<String, dynamic>>> fetchHistory(String userId) async {
    final snapshot = await firestore
        .collection('users')
        .doc(userId)
        .collection('history')
        .orderBy('completedAt', descending: true)
        .get();

    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  Future<void> saveWorkoutToHistory(String userId, Map<String, dynamic> entry) async {
   final docRef = await firestore
        .collection('users')
        .doc(userId)
        .collection('history')
        .add(entry);
  }
}