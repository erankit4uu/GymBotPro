import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gym_bot/features/home/data/models/workout_model.dart';

import '../../data/domain/entity/history_entry.dart';
import '../../data/domain/usecase/history_usecase.dart';

part  'history_event.dart';
part  'history_state.dart';

class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  final GetHistoryUseCase getHistory;
  final SaveWorkoutToHistoryUseCase saveWorkoutToHistory;

  HistoryBloc({required this.getHistory, required this.saveWorkoutToHistory}) : super(HistoryInitial()) {
    on<LoadHistory>((event, emit) async {
      emit(HistoryLoading());
      final result = await getHistory(event.userId);
      result.fold(
            (failure) => emit(HistoryError(failure.message)),
            (history) => emit(HistoryLoaded(history)),
      );
    });
    on<SaveWorkoutToHistory>((event, emit) async {
      emit(HistoryLoading());
      SaveHistoryParams params = SaveHistoryParams(userId: event.userId, entry: event.entry);
      final result = await saveWorkoutToHistory(params);
      result.fold(
            (failure) => emit(HistoryError(failure.message)),
            (history) => emit(HistoryAdded()),
      );
    });
  }

}