
part of 'history_bloc.dart';
abstract class HistoryState extends Equatable {
  @override
  List<Object> get props => [];
}

class HistoryInitial extends HistoryState {}
class HistoryLoading extends HistoryState {}
class HistoryAdded extends HistoryState {}
class HistoryLoaded extends HistoryState {
  final List<HistoryEntry> history;
  HistoryLoaded(this.history);
}
class HistoryError extends HistoryState {
  final String message;
  HistoryError(this.message);
}