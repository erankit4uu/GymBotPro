import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/error/failure.dart';
import '../../data/datasource/auth_repository_datasource.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, void>> login(String email, String password) async {
    try {
      await remoteDataSource.login(email, password);
      return const Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(AuthFailure(e.message ?? "Login failed"));
    }
  }

  @override
  Future<Either<Failure, void>> register(String email, String password, String name, String phone) async {
    try {
      await remoteDataSource.register(email, password, name, phone);
      return const Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(AuthFailure(e.message ?? "Registration failed"));
    }
  }


  @override
  Stream<bool> get isAuthenticated => remoteDataSource.authStateChanges;

  @override
  Future<Either<Failure, void>> logout() {
    return remoteDataSource.logout().then((_) => const Right(null));
  }
}