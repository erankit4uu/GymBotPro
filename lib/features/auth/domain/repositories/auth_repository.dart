import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';



abstract class AuthRepository {
  /// Signs in a user with email and password
  Future<Either<Failure, void>> login(String email, String password);

  /// Creates a new user account
  Future<Either<Failure, void>> register(String email, String password, String name, String phone);

  /// Signs the user out
  Future<Either<Failure, void>> logout();

  /// Gets the current authentication status
  Stream<bool> get isAuthenticated;
}