import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc({required this.authRepository}) : super(const AuthState()) {
    on<AuthInitiated>(_onAuthInitiated);
    on<UsernameAndPasswordSubmitted>(_onUsernameAndPasswordSubmitted);
    on<IdentifierFirstSubmitted>(_onIdentifierFirstSubmitted);
    on<EmailOtpSubmitted>(_onEmailOtpSubmitted);
    on<AuthReset>(_onAuthReset);
  }

  Future<void> handleResponse(
    Map<String, dynamic> response,
    Emitter<AuthState> emit,
  ) async {
    if (response['flowStatus'] == 'INCOMPLETE' ||
        response['flowStatus'] == 'FAIL_INCOMPLETE') {
      return emit(
        state.copyWith(
          status: AuthStatus.authInProgress,
          flowId: response['flowId'],
          nextAuthenticator:
              response['nextStep']['authenticators'][0]['authenticator'],
          nextAuthenticatorId:
              response['nextStep']['authenticators'][0]['authenticatorId'],
        ),
      );
    } else if (response['flowStatus'] == 'SUCCESS_COMPLETED') {
      return emit(state.copyWith(status: AuthStatus.authenticated));
    }
    return emit(
      state.copyWith(
        status: AuthStatus.error,
        errorMessage: response['message'] ?? 'Authentication failed',
      ),
    );
  }

  Future<void> _onAuthInitiated(
    AuthInitiated event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final response = await authRepository.initAuth();
      handleResponse(response, emit);
    } catch (e) {
      emit(
        state.copyWith(status: AuthStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onUsernameAndPasswordSubmitted(
    UsernameAndPasswordSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final response = await authRepository.usernameAndPassword(
        state.flowId!,
        state.nextAuthenticatorId!,
        event.username,
        event.password,
      );
      handleResponse(response, emit);
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          errorMessage: 'Authentication Error',
        ),
      );
    }
  }

  Future<void> _onIdentifierFirstSubmitted(
    IdentifierFirstSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final response = await authRepository.identifierFirst(
        state.flowId!,
        state.nextAuthenticatorId!,
        event.identifier,
      );
      handleResponse(response, emit);
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          errorMessage: 'Authentication Error',
        ),
      );
    }
  }

  Future<void> _onEmailOtpSubmitted(
    EmailOtpSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final response = await authRepository.emailOtp(
        state.flowId!,
        state.nextAuthenticatorId!,
        event.otpCode,
      );
      handleResponse(response, emit);
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          errorMessage: 'Authentication Error',
        ),
      );
    }
  }

  _onAuthReset(AuthReset event, Emitter<AuthState> emit) {
    emit(const AuthState());
  }
}
