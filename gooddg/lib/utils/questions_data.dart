import '../models/question_model.dart';

final List<Question> sampleQuestions = [
  // Level 1 - Basic Greetings and Simple Words
  Question(
    text: 'Como se diz "Olá" em inglês?',
    options: ['Hello', 'Goodbye', 'Thanks', 'Please'],
    correctOptionIndex: 0,
  ),
  Question(
    text: 'Qual é a tradução de "Thank you"?',
    options: ['Por favor', 'Com licença', 'Obrigado', 'Desculpe'],
    correctOptionIndex: 2,
  ),
  Question(
    text: 'Como se diz "Tchau" em inglês?',
    options: ['Hello', 'Hi', 'Good morning', 'Goodbye'],
    correctOptionIndex: 3,
  ),

  // Level 2 - Basic Animals and Colors
  Question(
    text: 'Como se diz "cachorro" em inglês?',
    options: ['Cat', 'Dog', 'Bird', 'Fish'],
    correctOptionIndex: 1,
  ),
  Question(
    text: 'Qual é a cor "blue" em português?',
    options: ['Vermelho', 'Verde', 'Azul', 'Amarelo'],
    correctOptionIndex: 2,
  ),
  Question(
    text: 'Como se diz "pássaro" em inglês?',
    options: ['Dog', 'Cat', 'Fish', 'Bird'],
    correctOptionIndex: 3,
  ),

  // Level 3 - Simple Sentences
  Question(
    text: 'Complete: "I ___ happy"',
    options: ['is', 'am', 'are', 'be'],
    correctOptionIndex: 1,
  ),
  Question(
    text: 'Qual é a tradução de "The cat is black"?',
    options: [
      'O gato é branco',
      'O gato é preto',
      'O cachorro é preto',
      'O gato está preto'
    ],
    correctOptionIndex: 1,
  ),
  Question(
    text: 'Complete: "She ___ a teacher"',
    options: ['am', 'are', 'is', 'be'],
    correctOptionIndex: 2,
  ),

  // Level 4 - Numbers and Time
  Question(
    text: 'Como se diz "três" em inglês?',
    options: ['One', 'Two', 'Three', 'Four'],
    correctOptionIndex: 2,
  ),
  Question(
    text: 'Que horas são "It\'s ten o\'clock"?',
    options: ['São 12 horas', 'São 10 horas', 'São 2 horas', 'São 8 horas'],
    correctOptionIndex: 1,
  ),
  Question(
    text: 'Como se diz "primeiro" em inglês?',
    options: ['One', 'First', 'Second', 'Third'],
    correctOptionIndex: 1,
  ),

  // Level 5 - Family Members
  Question(
    text: 'Como se diz "mãe" em inglês?',
    options: ['Mother', 'Father', 'Sister', 'Brother'],
    correctOptionIndex: 0,
  ),
  Question(
    text: 'Complete: "My ___ is a doctor."',
    options: ['father', 'fathers', 'father\'s', 'fathers\''],
    correctOptionIndex: 0,
  ),
  Question(
    text: '"Sister" significa "irmã"?',
    options: ['Verdadeiro', 'Falso'],
    correctOptionIndex: 0,
  ),

  // Level 6 - Food and Drinks
  Question(
    text: 'Como se diz "água" em inglês?',
    options: ['Water', 'Wine', 'Juice', 'Milk'],
    correctOptionIndex: 0,
  ),
  Question(
    text: 'Complete: "I want to eat ___."',
    options: ['pizza', 'a pizza', 'pizzas', 'the pizza'],
    correctOptionIndex: 0,
  ),
  Question(
    text: '"Apple" significa "maçã"?',
    options: ['Verdadeiro', 'Falso'],
    correctOptionIndex: 0,
  ),

  // Level 7 - Places
  Question(
    text: 'Como se diz "escola" em inglês?',
    options: ['School', 'Store', 'House', 'Park'],
    correctOptionIndex: 0,
  ),
  Question(
    text: 'Complete: "I go to the ___."',
    options: ['park', 'to park', 'parking', 'parks'],
    correctOptionIndex: 0,
  ),
  Question(
    text: '"Hospital" em inglês se escreve "hospital"?',
    options: ['Verdadeiro', 'Falso'],
    correctOptionIndex: 0,
  ),

  // Level 8 - Weather
  Question(
    text: 'Como se diz "está chovendo" em inglês?',
    options: ['It is raining', 'It is sunny', 'It is cold', 'It is hot'],
    correctOptionIndex: 0,
  ),
  Question(
    text: 'Complete: "The weather is ___."',
    options: ['cold', 'cold\'s', 'colds', 'colding'],
    correctOptionIndex: 0,
  ),
  Question(
    text: '"Snow" significa "neve"?',
    options: ['Verdadeiro', 'Falso'],
    correctOptionIndex: 0,
  ),

  // Level 9 - Hobbies
  Question(
    text: 'Como se diz "jogar futebol" em inglês?',
    options: ['Play football', 'Play soccer', 'Play ball', 'Play game'],
    correctOptionIndex: 0,
  ),
  Question(
    text: 'Complete: "I like to ___ books."',
    options: ['read', 'reading', 'reads', 'readed'],
    correctOptionIndex: 0,
  ),
  Question(
    text: '"Swimming" significa "nadar"?',
    options: ['Verdadeiro', 'Falso'],
    correctOptionIndex: 0,
  ),

  // Level 10 - Common Verbs
  Question(
    text: 'Como se diz "correr" em inglês?',
    options: ['Run', 'Walk', 'Jump', 'Dance'],
    correctOptionIndex: 0,
  ),
  Question(
    text: 'Complete: "She ___ to dance."',
    options: ['likes', 'like', 'liking', 'liked'],
    correctOptionIndex: 0,
  ),
  Question(
    text: '"Sleep" significa "dormir"?',
    options: ['Verdadeiro', 'Falso'],
    correctOptionIndex: 0,
  ),
];