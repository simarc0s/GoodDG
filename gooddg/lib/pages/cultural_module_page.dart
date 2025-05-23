import 'package:flutter/material.dart';

class CulturalModulePage extends StatelessWidget {
  const CulturalModulePage({super.key});

  @override
  Widget build(BuildContext context) {
    final facts = [
      {
        'title': 'A Origem do Inglês',
        'description':
            'O inglês começou como uma mistura de dialetos germânicos trazidos pelos Anglo-Saxões para a Grã-Bretanha no século V. Hoje, é a língua mais falada do mundo!',
        'icon': Icons.history,
        'imageUrl': 'assets/images/english_origin.jpg',
      },
      {
        'title': 'Palavras Emprestadas',
        'description':
            'Mais de 60% das palavras em inglês têm origens gregas ou latinas. Por exemplo, "photograph" vem do grego "photos" (luz) e "graphein" (escrever).',
        'icon': Icons.book,
      },
      {
        'title': 'Facto Curioso',
        'description':
            'A palavra mais longa em inglês tem 45 letras: "pneumonoultramicroscopicsilicovolcanoconiosis", uma doença pulmonar causada pela inalação de poeira vulcânica.',
        'icon': Icons.lightbulb,
        'imageUrl': 'assets/images/longest_word.jpg',
      },
      {
        'title': 'Shakespeare',
        'description':
            'William Shakespeare inventou mais de 1700 palavras comuns que usamos hoje, incluindo "assassination", "bedroom" e "uncomfortable".',
        'icon': Icons.theater_comedy,
        'imageUrl': 'assets/images/shakespeare.jpg',
      },
      {
        'title': 'Emoji Origins',
        'description':
            'A palavra "emoji" não é inglesa! Vem do japonês: "e" (imagem) + "moji" (caractere). Mas hoje é usada globalmente em inglês.',
        'icon': Icons.emoji_emotions,
        'imageUrl': 'assets/images/emoji.jpg',
      },
      {
        'title': 'Inglês Global',
        'description':
            'O inglês é língua oficial em 67 países diferentes e é falado por mais de 1.5 bilhão de pessoas no mundo todo!',
        'icon': Icons.public,
        'imageUrl': 'assets/images/global_english.png',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Módulo Cultural'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.indigo.shade50,
              Colors.white,
            ],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: facts.length,
          itemBuilder: (context, index) {
            final fact = facts[index];
            return Card(
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 16.0),
              child: ExpansionTile(
                leading: Icon(
                  fact['icon'] as IconData,
                  color: Colors.indigo,
                  size: 32,
                ),
                title: Text(
                  fact['title'] as String,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
                children: [
                  if (fact.containsKey('imageUrl'))
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        fact['imageUrl'] as String,
                        fit: BoxFit.cover,
                        height: 200,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 200,
                            color: Colors.grey[200],
                            child: const Center(
                              child: Icon(
                                Icons.image_not_supported,
                                size: 40,
                                color: Colors.grey,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      fact['description'] as String,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
