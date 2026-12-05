import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_config.dart';

class ApiServices {
  ApiServices._();

  static final ApiServices _instance = ApiServices._();

  factory ApiServices() => _instance;

  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, dynamic>? params,
  }) async {
    final url = Uri.https(ApiConfig.baseUrl, "v2/$endpoint", {
      "apiKey": ApiConfig.apiKey,
      ...?params,
    });

    final http.Response response = await http
        .get(url)
        .timeout(const Duration(seconds: 20));
    final Object? decodedResponse = jsonDecode(response.body);
    if (decodedResponse is! Map<String, dynamic>) {
      throw const FormatException(
        'The news service returned an invalid response.',
      );
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      final message = decodedResponse['message'];
      throw Exception(
        'News service error (${response.statusCode})'
        '${message is String ? ': $message' : ''}',
      );
    }
    return decodedResponse;
  }
}
