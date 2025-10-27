import 'package:equatable/equatable.dart';

enum AuthStatus { initial, loading, authInProgress, authenticated, error }

class AuthState extends Equatable {
  final AuthStatus status;
  final String? flowId;
  final String? nextAuthenticator;
  final String? nextAuthenticatorId;
  final String? message;
  final String? errorMessage;

  const AuthState({
    this.status = AuthStatus.initial,
    this.flowId,
    this.nextAuthenticator,
    this.nextAuthenticatorId,
    this.message,
    this.errorMessage,
  });

  AuthState copyWith({
    AuthStatus? status,
    String? flowId,
    String? nextAuthenticator,
    String? nextAuthenticatorId,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      flowId: flowId ?? this.flowId,
      nextAuthenticator: nextAuthenticator ?? this.nextAuthenticator,
      nextAuthenticatorId: nextAuthenticatorId ?? this.nextAuthenticatorId,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    flowId,
    nextAuthenticator,
    nextAuthenticatorId,
    errorMessage,
  ];
}
