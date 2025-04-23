import 'package:flutter/material.dart';
import 'package:hive/hive.dart';  // Importa Hive para acesso à box
import 'quiz_page.dart';

class LevelsPage extends StatefulWidget {
  const LevelsPage({super.key});

  @override
  State<LevelsPage> createState() => _LevelsPageState();
}

class _LevelsPageState extends State<LevelsPage> {
  int highestLevelUnlocked = 1;
  final int totalLevels = 5;

  @override
  void initState() {
    super.initState();

    // Lê o valor do nível desbloqueado da box 'userData'
    final box = Hive.box('userData');
    highestLevelUnlocked = box.get('highestLevel', defaultValue: 1); // Valor padrão 1 se não existir
  }

  void _onLevelPressed(int level) async {
    // Inicia o quiz e espera o resultado
    bool passed = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => QuizPage(level: level)),
    );

    if (mounted && passed) {
      // Simula que o próximo nível é desbloqueado apenas se o usuário acertar
      setState(() {
        if (level == highestLevelUnlocked && level < totalLevels) {
          highestLevelUnlocked++;
        }
      });

      // Salva o novo nível no Hive
      final box = Hive.box('userData');
      box.put('highestLevel', highestLevelUnlocked);  // Guarda o novo nível desbloqueado
    } else if (mounted) {
      // Se não passou, mostra uma mensagem de erro
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Você não passou neste nível! Tente novamente.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Níveis')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: totalLevels,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 2, // Retângulos mais largos
          ),
          itemBuilder: (context, index) {
            final level = index + 1;
            final isUnlocked = level <= highestLevelUnlocked;

            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0), // Espaçamento inferior entre os botões
              child: ElevatedButton(
                onPressed: isUnlocked ? () => _onLevelPressed(level) : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isUnlocked ? Colors.blue : Colors.grey,
                  minimumSize: const Size(double.infinity, 50), // Botões mais largos
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12), // Bordas arredondadas
                  ),
                ),
                child: Text(
                  'Nível $level',
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
