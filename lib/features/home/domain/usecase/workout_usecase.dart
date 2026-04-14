import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/workout.dart';
import '../repositories/workout_repository.dart';

class GetWorkoutsUseCase implements UseCase<List<Workout>, WorkoutParams> {
  final WorkoutRepository repository;

  GetWorkoutsUseCase(this.repository);

  @override
  Future<Either<Failure, List<Workout>>> call(WorkoutParams params) async {
    return await repository.getWorkouts(
      params.collection,
      params.level,
      params.lastDoc,
      params.limit,
    );
  }
}

class WorkoutParams extends Equatable {
  final String collection;
  final String? level;
  final DocumentSnapshot? lastDoc;
  final int limit;

  const WorkoutParams({
    required this.collection,
    this.lastDoc,
    this.level,
    this.limit = 10,
  });

  @override
  List<Object?> get props => [collection, level, lastDoc, limit];
}