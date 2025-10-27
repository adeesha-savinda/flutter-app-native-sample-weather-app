import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiClient {
  final http.Client httpClient;
  final FlutterSecureStorage secureStorage;

  final String apiUrl = dotenv.env['OPENWEATHER_API_URL']!;
  final String apiKey = dotenv.env['OPENWEATHER_API_KEY']!;

  ApiClient({required this.httpClient, required this.secureStorage});

  Future<Map<String, String>> _getHeaders() async {
    final token = await secureStorage.read(key: 'auth_token');

    return {
      'Content-type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Request Failed: ${response.statusCode}');
    }
  }

  Future<dynamic> get(String path, Map<String, String> queryParams) async {
    final headers = await _getHeaders();
    final response = await httpClient.get(
      Uri.parse(
        '$apiUrl$path',
      ).replace(queryParameters: queryParams..addAll({'appid': apiKey})),
      headers: headers,
    );
    return _handleResponse(response);
  }

  Future<dynamic> post(String url, Map<String, dynamic> body) async {
    final headers = await _getHeaders();
    final response = await httpClient.post(
      Uri.parse(url),
      headers: headers,
      body: jsonEncode(body),
    );
    return _handleResponse(response);
  }
}
