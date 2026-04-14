import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase implements UseCase<void, RegisterParams> {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(RegisterParams params) async {
    return await repository.register(params.email, params.password, params.name, params.phone);
  }
}

class RegisterParams extends Equatable {
  final String email;
  final String password;
  final String name;
  final String phone;


  const RegisterParams({required this.email, required this.password, required this.name, required this.phone});

  @override
  List<Object> get props => [email, password, name, phone];
}