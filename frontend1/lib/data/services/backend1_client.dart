import 'dart:convert';

import 'package:http/http.dart' as http;

class Backend1Client {
  Backend1Client({this.baseUrl = 'http://localhost:8000'});

  final String baseUrl;

  Future<Map<String, dynamic>> health() async {
    final response = await http.get(Uri.parse('$baseUrl/api/health/'));
    if (response.statusCode != 200) {
      throw Exception('backend1 returned ${response.statusCode}');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> token(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/token/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );
    if (response.statusCode != 200) {
      throw Exception('token request failed: ${response.statusCode}');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}
