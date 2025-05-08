import '../models/question_model.dart';

final List<Question> sampleQuestions = [
  // Escolha Multipla
  Question(
    question: 'Qual é a tradução de "casa" em inglês?',
    options: ['House', 'Car', 'Book', 'Table'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: 'A palavra "casa" em inglês é "house".',
  ),
  Question(
    question: 'Como se diz "Bom dia" em inglês?',
    options: ['Good morning', 'Good night', 'Good afternoon', 'Hello'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: '"Bom dia" em inglês é "good morning".',
  ),
  Question(
    question: 'Qual é o verbo correto? "Eu ___ um livro."',
    options: ['read', 'eat', 'drink', 'play'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: 'O verbo correto é "read" (ler), pois lê-se um livro.',
  ),

  // Verdadeiro ou Falso
  Question(
    question: 'A palavra "dog" significa "cão".',
    options: ['Verdadeiro', 'Falso'],
    correctIndex: 0,
    type: 'true_false',
    explanation: '"Dog" significa "cão" em português.',
  ),
  Question(
    question: 'Em inglês, "carro" é "cat".',
    options: ['Verdadeiro', 'Falso'],
    correctIndex: 1,
    type: 'true_false',
    explanation: '"Carro" em inglês é "car". "Cat" significa "gato".',
  ),
  Question(
    question: 'Diz-se "I am" para "Eu sou".',
    options: ['Verdadeiro', 'Falso'],
    correctIndex: 0,
    type: 'true_false',
    explanation: '"I am" é a forma correta de dizer "Eu sou" em inglês.',
  ),

  // Preencher a Palavra
  Question(
    question: 'Eu ___ à escola todos os dias.',
    options: ['go', 'eat', 'read', 'sleep'],
    correctIndex: 0,
    type: 'fill_in_the_blank',
    explanation: 'A palavra correta é "go" (ir), pois vais à escola.',
  ),
  Question(
    question: 'Ela ___ um telemóvel novo.',
    options: ['has', 'eats', 'runs', 'sings'],
    correctIndex: 0,
    type: 'fill_in_the_blank',
    explanation: 'A palavra correta é "has" (tem), pois ela tem um telemóvel.',
  ),
  Question(
    question: 'Nós ___ em Lisboa.',
    options: ['live', 'drink', 'play', 'write'],
    correctIndex: 0,
    type: 'fill_in_the_blank',
    explanation: 'A palavra correta é "live" (viver), pois nós vivemos em Lisboa.',
  ),
];