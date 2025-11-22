import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitiated extends AuthEvent {}

class UsernameAndPasswordSubmitted extends AuthEvent {
  final String username;
  final String password;

  UsernameAndPasswordSubmitted({
    required this.username,
    required this.password,
  });

  @override
  List<Object?> get props => [username, password];
}

class IdentifierFirstSubmitted extends AuthEvent {
  final String identifier;

  IdentifierFirstSubmitted({required this.identifier});

  @override
  List<Object?> get props => [identifier];
}

class EmailOtpSubmitted extends AuthEvent {
  final String otpCode;

  EmailOtpSubmitted({required this.otpCode});

  @override
  List<Object?> get props => [otpCode];
}

class AuthReset extends AuthEvent {}

class LogoutInititated extends AuthEvent {}
