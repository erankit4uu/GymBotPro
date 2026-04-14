import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:gym_bot/features/home/data/models/workout_model.dart';
import '../../../../core/error/failure.dart';
import '../entities/workout.dart';

abstract class WorkoutRepository {
  Future<Either<Failure, List<WorkoutModel>>> getWorkouts(String collection,
  String? level,
  DocumentSnapshot? lastDoc,
  int limit);
}