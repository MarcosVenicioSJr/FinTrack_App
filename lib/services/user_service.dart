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
}
