import 'package:flutter/material.dart';
import 'components/login.dart'; // Importe o widget Login

void main() => runApp(const AppBarApp());

class AppBarApp extends StatelessWidget {
  const AppBarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: AppBarExample());
  }
}

class AppBarExample extends StatelessWidget {
  const AppBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fin Track'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple[400],
      ),
      body: const Login(
        email: 'usuario@email.com',
        password: 'senha123',
      ),
    );
  }
}