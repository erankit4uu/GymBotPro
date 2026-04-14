import 'package:dartz/dartz.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gym_bot/core/error/failure.dart';
import 'package:gym_bot/features/home/data/models/workout_model.dart';
import '../../data/datasources/workout_remote_datasource.dart';
import '../../domain/entities/workout.dart';
import '../../domain/repositories/workout_repository.dart';

class WorkoutRepositoryImpl implements WorkoutRepository {
  final WorkoutRemoteDataSource remoteDataSource;

  WorkoutRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<WorkoutModel>>> getWorkouts(String collection, String? level, DocumentSnapshot<Object?>? lastDoc, int limit) async{
      try {
        final models = await remoteDataSource.getWorkoutsPaginated(
          collection: collection,
          level: level,
          lastDoc: lastDoc,
          limit: limit,
        );
        return Right(models);
      } on FirebaseException catch (e) {
        return Left(ServerFailure(e.message ?? "Firestore error occurred"));
      } catch (e) {
        return const Left(ServerFailure("An unexpected error occurred"));
      }
  }

  // @override
  // Future<Either<Failure, List<WorkoutModel>>> getWorkouts({
  //   required String collection,
  //   String? level,
  //   DocumentSnapshot? lastDoc,
  //   int limit = 10,
  // }) async {
  //   try {
  //     final models = await remoteDataSource.getWorkoutsPaginated(
  //       collection: collection,
  //       level: level,
  //       lastDoc: lastDoc,
  //       limit: limit,
  //     );
  //     return Right(models);
  //   } on FirebaseException catch (e) {
  //     return Left(ServerFailure(e.message ?? "Firestore error occurred"));
  //   } catch (e) {
  //     return const Left(ServerFailure("An unexpected error occurred"));
  //   }
  // }


}