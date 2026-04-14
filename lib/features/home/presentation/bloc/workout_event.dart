
part of 'workout_bloc.dart';
abstract class WorkoutEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadWorkouts extends WorkoutEvent {
  final String collection;
  final String? level; // Optional: beginner, intermediate, advanced

  LoadWorkouts({required this.collection, this.level});

  @override
  List<Object?> get props => [collection, level];
}

class LoadMoreWorkouts extends WorkoutEvent {
  final String collection;
  final String? level;

  LoadMoreWorkouts({required this.collection, this.level});

  @override
  List<Object?> get props => [collection, level];
}