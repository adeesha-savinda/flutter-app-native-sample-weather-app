import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;

  AuthRepositoryImpl({required this.authRemoteDataSource});

  @override
  Future<Map<String, dynamic>> initAuth() async {
    return await authRemoteDataSource.initAuth();
  }

  @override
  Future<Map<String, dynamic>> usernameAndPassword(
    String currentFlowId,
    String nextAuthenticatorId,
    String username,
    String password,
  ) async {
    return await authRemoteDataSource.usernameAndPassword(
      currentFlowId,
      nextAuthenticatorId,
      username,
      password,
    );
  }

  @override
  Future<Map<String, dynamic>> emailOtp(
    String currentFlowId,
    String nextAuthenticatorId,
    String otpCode,
  ) async {
    return await authRemoteDataSource.emailOtp(
      currentFlowId,
      nextAuthenticatorId,
      otpCode,
    );
  }

  @override
  Future<bool> isAuthenticated() {
    // TODO: implement isAuthenticated
    throw UnimplementedError();
  }

  @override
  Future<void> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }

  @override
  Future<Map<String, dynamic>> identifierFirst(
    String currentFlowId,
    String nextAuthenticatorId,
    String identifier,
  ) async {
    return await authRemoteDataSource.identifierFirst(
      currentFlowId,
      nextAuthenticatorId,
      identifier,
    );
  }
}
