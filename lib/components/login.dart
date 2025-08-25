import 'package:fin_track/components/create_user.dart';
import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  final String email;
  final String password;

  const Login({required this.email, required this.password});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            decoration: InputDecoration(
              labelText: 'Email',
              hintText: "Digite seu email",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ),
          const SizedBox(height: 30.0),
          TextField(
            decoration: InputDecoration(
              labelText: 'Password',
              hintText: "Digite sua senha",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            obscureText: true,
          ),
          const SizedBox(height: 30.0),
          ElevatedButton(
            onPressed: () {
              print("Login button pressed");
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12), // Bordas arredondadas
              ),
              textStyle: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            child: const Text("Login"), // Use const aqui
          ),
          const SizedBox(height: 16.0),
          TextButton(
            onPressed: () {
              Navigator.push(context, 
              MaterialPageRoute(builder: (context) => const Cadastro())
              );
            },
            child: const Text(
              "Não possui uma conta? Clique aqui!",
              style: TextStyle(
                color: Colors.deepPurple,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
