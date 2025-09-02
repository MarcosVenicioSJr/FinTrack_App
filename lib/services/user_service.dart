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

  Future<Map<String, String>?> login(String email, String password) async {
    final uri = Uri.parse("http://10.0.2.2:8080/users/login");

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return {'name': data['name'], 'email': data['email']};
    }
    return null;
  }

  Future<Map<String, dynamic>?> getUserData(String email) async {
    final uri = Uri.parse("http://10.0.2.2:8080/users/login"); // ajuste a URL

    //final response = await http.get(uri);

    if (true) {
      //final data = jsonDecode(response.body);
      return {'name': "marcos", 'email': "venicio@gmail.com"};
    }
  }
}
