import 'dart:convert';

import 'package:http/http.dart' as http;

class Backend2Client {
  Backend2Client({this.baseUrl = 'http://localhost:8001'});

  final String baseUrl;

  Future<Map<String, dynamic>> health() async {
    final response = await http.get(Uri.parse('$baseUrl/api/health/'));
    if (response.statusCode != 200) {
      throw Exception('backend2 returned ${response.statusCode}');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Uri authorizationUri({
    required String clientId,
    required String redirectUri,
    String scope = 'openid email profile',
  }) {
    return Uri.parse('$baseUrl/openid/authorize/').replace(
      queryParameters: {
        'client_id': clientId,
        'response_type': 'code',
        'redirect_uri': redirectUri,
        'scope': scope,
      },
    );
  }
}
