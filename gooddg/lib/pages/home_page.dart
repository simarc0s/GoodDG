import 'package:flutter/material.dart';
import 'levels_page.dart'; // Importação da página de níveis

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GoodDG'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Bem-vindo ao GoodDG!', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LevelsPage()),
                );
              },
              child: const Text('Ver Níveis'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Navegar para módulo cultural
              },
              child: const Text('Módulo Cultural'),
            ),
          ],
        ),
      ),
    );
  }
}
