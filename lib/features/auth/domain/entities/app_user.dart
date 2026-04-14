import 'package:equatable/equatable.dart';

class AppUser extends Equatable {
  final String id;
  final String email;
  final String name;
  final String phoneNumber;

  const AppUser({
    required this.id,
    required this.email,
    required this.name,
    required this.phoneNumber,
  });

  @override
  List<Object?> get props => [id, email, name, phoneNumber];
}