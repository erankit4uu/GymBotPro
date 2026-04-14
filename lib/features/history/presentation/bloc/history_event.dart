
part of 'history_bloc.dart';

abstract class HistoryEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoadHistory extends HistoryEvent {
  final String userId;
  LoadHistory(this.userId);
}
class SaveWorkoutToHistory extends HistoryEvent {
  final String userId;
  final HistoryEntry entry;

  SaveWorkoutToHistory({required this.userId, required this.entry});

  @override
  List<Object> get props => [userId, entry];
}