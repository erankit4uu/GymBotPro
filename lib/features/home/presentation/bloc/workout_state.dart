
part of 'workout_bloc.dart';


abstract class WorkoutState extends Equatable {
  @override
  List<Object?> get props => [];
}

class WorkoutInitial extends WorkoutState {}

class WorkoutLoading extends WorkoutState {}

class WorkoutLoaded extends WorkoutState {
  final List<Workout> workouts;
  final bool hasReachedMax;

  WorkoutLoaded({required this.workouts, this.hasReachedMax = false});

  WorkoutLoaded copyWith({List<Workout>? workouts, bool? hasReachedMax}) {
    return WorkoutLoaded(
      workouts: workouts ?? this.workouts,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object?> get props => [workouts, hasReachedMax];
}

class WorkoutError extends WorkoutState {
  final String message;
  WorkoutError(this.message);

  @override
  List<Object?> get props => [message];
}