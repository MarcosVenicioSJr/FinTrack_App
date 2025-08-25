import 'package:http/http.dart' as http;

class UserService {
  Future<bool> createUser(String nome, String email, String password) async{
    final url = Uri.parse("uri");

    final response = await http.post(
      url,
      body: {
        'nome': nome,
        'email': email,
        'password': password,
      }
    );

    return response.statusCode == 201;
  }
}