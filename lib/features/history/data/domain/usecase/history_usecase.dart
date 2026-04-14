import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/usecase/usecase.dart';

import '../entity/history_entry.dart';
import '../repository/history_repository_impl.dart';

class GetHistoryUseCase implements UseCase<List<HistoryEntry>, String> {
  final HistoryRepository repository;

  GetHistoryUseCase(this.repository);

  @override
  Future<Either<Failure, List<HistoryEntry>>> call(String userId) async {
    return await repository.getUserHistory(userId);
  }
}

class SaveHistoryParams extends Equatable {
  final String userId;
  final HistoryEntry entry;

  const SaveHistoryParams({required this.userId, required this.entry});

  @override
  List<Object?> get props => [userId, entry];
}

class SaveWorkoutToHistoryUseCase implements UseCase<void, SaveHistoryParams> {
  final HistoryRepository repository;

  SaveWorkoutToHistoryUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(SaveHistoryParams params) async {
    return await repository.saveWorkoutToHistory(params.userId, params.entry);
  }
}
