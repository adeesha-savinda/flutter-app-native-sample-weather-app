abstract class AuthRepository {
  Future<Map<String, dynamic>> initAuth();
  Future<Map<String, dynamic>> usernameAndPassword(
    String currentFlowId,
    String nextAuthenticatorId,
    String username,
    String password,
  );
  Future<Map<String, dynamic>> identifierFirst(
    String currentFlowId,
    String nextAuthenticatorId,
    String identifier,
  );
  Future<Map<String, dynamic>> emailOtp(
    String currentFlowId,
    String nextAuthenticatorId,
    String otpCode,
  );
  Future<void> logout();
  Future<bool> isAuthenticated();
}
