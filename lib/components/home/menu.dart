import 'package:fin_track/components/menu_card/profile.dart';
import 'package:flutter/material.dart';

class Menu extends StatelessWidget {
  final String nomeUsuario;
  final String emailUsuario;

  const Menu({super.key, required this.nomeUsuario, required this.emailUsuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bem-vindo, $nomeUsuario!'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple[400],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildMenuCard(
              icon: Icons.account_circle,
              title: 'Perfil',
              color: Colors.deepPurple,
              onTap: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Profile(emailUsuario: 'narcos@gmail.com')));
              },
            ),
            _buildMenuCard(
              icon: Icons.settings,
              title: 'Configurações',
              color: Colors.teal,
              onTap: () {
                // Navegar para tela de configurações
              },
            ),
            _buildMenuCard(
              icon: Icons.bar_chart,
              title: 'Relatórios',
              color: Colors.orange,
              onTap: () {
                // Navegar para relatórios
              },
            ),
            _buildMenuCard(
              icon: Icons.logout,
              title: 'Sair',
              color: Colors.red,
              onTap: () {
                // Fazer logout
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: color),
              const SizedBox(height: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
