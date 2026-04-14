
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';

part 'auth_state.dart';

part 'auth_event.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;

  AuthBloc({required this.loginUseCase, required this.registerUseCase}) : super(AuthInitial()) {
    on<LoginSubmitted>((event, emit) async {
      emit(AuthLoading());
      final result = await loginUseCase(LoginParams(email: event.email, password: event.password));
      result.fold(
            (failure) => emit(AuthFailure(failure.message)),
            (_) => emit(AuthSuccess()),
      );
    });

    on<RegisterSubmitted>((event, emit) async {
      emit(AuthLoading());
      final result = await registerUseCase(RegisterParams(email: event.email, password: event.password, name: event.name, phone: event.phone));
      result.fold(
            (failure) => emit(AuthFailure(failure.message)),
            (_) => emit(AuthSuccess()),
      );
    });
  }
}