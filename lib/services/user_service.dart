import 'package:http/http.dart' as http;
import 'dart:convert';

class UserService {
  Future<bool> createUser(String nome, String email, String password) async {
    final url = Uri.parse("");

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': nome, 'email': email, 'password': password}),
    );

    return response.statusCode == 201;
  }

  Future<String?> login(String email, String password) async {
    final uri = Uri.parse("");

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['nome'];
    }
    return null;
  }
}
