
part of 'auth_bloc.dart';
abstract class AuthEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoginSubmitted extends AuthEvent {
  final String email;
  final String password;
  LoginSubmitted(this.email, this.password);
}

class RegisterSubmitted extends AuthEvent {
  final String email;
  final String password;
  final String name;
  final String phone;
  RegisterSubmitted(this.email, this.password, this.name, this.phone);
}