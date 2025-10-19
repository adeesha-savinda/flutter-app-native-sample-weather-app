import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AuthClient {
  final http.Client httpClient;
  final FlutterSecureStorage secureStorage;

  final idpUrl = dotenv.env['IDP_URL'];

  AuthClient({required this.httpClient, required this.secureStorage});

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Request Failed: ${response.statusCode}');
    }
  }

  Future<dynamic> get(String url, Map<String, String> headers) async {
    final response = await httpClient.get(
      Uri.parse('$idpUrl$url'),
      headers: headers,
    );
    return _handleResponse(response);
  }

  Future<dynamic> post(
    String url,
    Map<String, String> headers,
    dynamic body,
  ) async {
    final response = await httpClient.post(
      Uri.parse('$idpUrl$url'),
      headers: headers,
      body: body,
    );
    return _handleResponse(response);
  }
}
