import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import '../../../../../core/error/failure.dart';
import '../../datasources/history_remote_datasource.dart';

import '../entity/history_entry.dart';

abstract class HistoryRepository {
  Future<Either<Failure, List<HistoryEntry>>> getUserHistory(String userId);
  Future<Either<Failure, void>> saveWorkoutToHistory(String userId, HistoryEntry entry);
}

class HistoryRepositoryImpl implements HistoryRepository {
  final HistoryRemoteDataSource remoteDataSource;
  HistoryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<HistoryEntry>>> getUserHistory(String userId) async {
    try {
      final data = await remoteDataSource.fetchHistory(userId);
      final history = data.map((item) {
        return HistoryEntry.fromFirestore(item as Map<String, dynamic>, item['id'] ?? '');
      }).toList();
      return Right(history);
    } catch (e) {
      return const Left(ServerFailure("Failed to load workout history."));
    }
  }

  @override
  Future<Either<Failure, void>> saveWorkoutToHistory(String userId, HistoryEntry entry) async {
    try {
      await remoteDataSource.saveWorkoutToHistory(userId, entry.toFirestore());
      return const Right(null);
    } catch (e) {
      return const Left(ServerFailure("Failed to save workout to history."));
    }
  }
}
