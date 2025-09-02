import 'package:fin_track/services/user_service.dart';
import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  final String emailUsuario;
  const Profile({super.key, this.emailUsuario = ''});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  Map<String, dynamic>? userData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchUserData();
  }

  Future<void> fetchUserData() async {
    UserService userService = UserService();
    final data = await userService.getUserData(widget.emailUsuario);
    setState(() {
      userData = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    } else if (userData == null) {
      return const Center(child: Text('Erro ao carregar dados do usuário'));
    } else {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Nome: ${userData!['name']}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              'Email: ${userData!['email']}',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      );
    }
  }
}
