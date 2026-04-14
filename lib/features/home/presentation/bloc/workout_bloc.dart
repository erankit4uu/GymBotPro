import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/workout_model.dart';
import '../../domain/entities/workout.dart';
import '../../domain/usecase/workout_usecase.dart';

part 'workout_event.dart';
part 'workout_state.dart';

class WorkoutBloc extends Bloc<WorkoutEvent, WorkoutState> {
  final GetWorkoutsUseCase getWorkouts;
  static const int _limit = 10;

  WorkoutBloc({required this.getWorkouts}) : super(WorkoutInitial()) {
    on<LoadWorkouts>(_onLoadWorkouts);
    on<LoadMoreWorkouts>(_onLoadMoreWorkouts);
  }

  Future<void> _onLoadWorkouts(LoadWorkouts event, Emitter<WorkoutState> emit) async {
    emit(WorkoutLoading());
    final result = await getWorkouts(WorkoutParams(
      collection: event.collection,
      level: event.level,
      limit: _limit,
    ));

    result.fold(
      (failure) => emit(WorkoutError(failure.message)),
      (workouts) => emit(WorkoutLoaded(
        workouts: workouts,
        hasReachedMax: workouts.length < _limit,
      )),
    );
  }

  Future<void> _onLoadMoreWorkouts(LoadMoreWorkouts event, Emitter<WorkoutState> emit) async {
    if (state is! WorkoutLoaded) return;
    final currentState = state as WorkoutLoaded;
    if (currentState.hasReachedMax) return;

    // Get the last document snapshot from our model to paginate
    final lastDoc = (currentState.workouts.last as WorkoutModel).snapshot;

    final result = await getWorkouts(WorkoutParams(
      collection: event.collection,
      level: event.level,
      limit: _limit,
      lastDoc: lastDoc,
    ));

    result.fold(
      (failure) => null, // Silently fail or emit a side-effect
      (newWorkouts) {
        if (newWorkouts.isEmpty) {
          emit(currentState.copyWith(hasReachedMax: true));
        } else {
          emit(WorkoutLoaded(
            workouts: currentState.workouts + newWorkouts,
            hasReachedMax: newWorkouts.length < _limit,
          ));
        }
      },
    );
  }
}
