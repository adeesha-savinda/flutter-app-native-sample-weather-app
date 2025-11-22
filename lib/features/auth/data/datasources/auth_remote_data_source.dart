import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../../../../core/api/auth_client.dart';

abstract class AuthRemoteDataSource {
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
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final AuthClient authClient;

  final clientId = dotenv.env['CLIENT_ID'];
  final redirectUri = dotenv.env['REDIRECT_URI'];
  final scope = dotenv.env['SCOPE'];

  AuthRemoteDataSourceImpl({required this.authClient});

  @override
  Future<Map<String, dynamic>> initAuth() async {
    final Map<String, String> formData = {
      'client_id': clientId!,
      'response_type': 'code',
      'redirect_uri': redirectUri!,
      'scope': scope!,
      'response_mode': 'direct',
    };
    final response = await authClient.post(
      // URL
      '/oauth2/authorize/',
      // header
      {
        'Accept': 'application/json',
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      // body
      formData,
    );
    return response;
  }

  @override
  Future<void> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }

  @override
  Future<Map<String, dynamic>> emailOtp(
    String currentFlowId,
    String nextAuthenticatorId,
    String otpCode,
  ) async {
    final response = await authClient.post(
      '/oauth2/authn',
      {'Accept': 'application/json', 'Content-Type': 'application/json'},
      jsonEncode({
        'flowId': currentFlowId,
        'selectedAuthenticator': {
          'authenticatorId': nextAuthenticatorId,
          'params': {'OTPCode': otpCode},
        },
      }),
    );
    return response;
  }

  @override
  Future<Map<String, dynamic>> usernameAndPassword(
    String currentFlowId,
    String nextAuthenticatorId,
    String username,
    String password,
  ) async {
    final response = await authClient.post(
      '/oauth2/authn',
      {'Accept': 'application/json', 'Content-Type': 'application/json'},
      jsonEncode({
        'flowId': currentFlowId,
        'selectedAuthenticator': {
          'authenticatorId': nextAuthenticatorId,
          'params': {'username': username, 'password': password},
        },
      }),
    );
    return response;
  }

  @override
  Future<Map<String, dynamic>> identifierFirst(
    String currentFlowId,
    String nextAuthenticatorId,
    String identifier,
  ) async {
    final response = await authClient.post(
      '/oauth2/authn',
      {'Accept': 'application/json', 'Content-Type': 'application/json'},
      jsonEncode({
        'flowId': currentFlowId,
        'selectedAuthenticator': {
          'authenticatorId': nextAuthenticatorId,
          'params': {'username': identifier},
        },
      }),
    );
    return response;
  }
}
