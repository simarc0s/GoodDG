import '../models/question_model.dart';

final List<Question> sampleQuestions = [
  // Level 1 - Basic Greetings and Simple Words
  Question(
    question: 'Como se diz "Olá" em inglês?',
    options: ['Hello', 'Goodbye', 'Thanks', 'Please'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: '"Hello" é a forma de dizer "Olá" em inglês.',
  ),
  Question(
    question: 'Qual é a tradução de "casa" em inglês?',
    options: ['House', 'Car', 'Book', 'Table'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: 'A palavra "casa" em inglês é "house".',
  ),
  Question(
    question: 'Good morning significa "bom dia".',
    options: ['Verdadeiro', 'Falso'],
    correctIndex: 0,
    type: 'true_false',
    explanation: '"Good morning" é a forma correta de dizer "bom dia" em inglês.',
  ),

  // Level 2 - Basic Animals and Colors
  Question(
    question: 'Como se diz "cachorro" em inglês?',
    options: ['Dog', 'Cat', 'Bird', 'Fish'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: '"Dog" é a palavra em inglês para "cachorro".',
  ),
  Question(
    question: 'Qual é a cor "blue" em português?',
    options: ['Azul', 'Verde', 'Vermelho', 'Amarelo'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: '"Blue" significa "azul" em português.',
  ),
  Question(
    question: 'A palavra "cat" significa "gato".',
    options: ['Verdadeiro', 'Falso'],
    correctIndex: 0,
    type: 'true_false',
    explanation: '"Cat" é a palavra em inglês para "gato".',
  ),

  // Level 3 - Simple Sentences
  Question(
    question: 'Complete: "I ___ a student."',
    options: ['am', 'is', 'are', 'be'],
    correctIndex: 0,
    type: 'fill_in_the_blank',
    explanation: 'Usamos "am" com o pronome "I" - "Eu sou um estudante".',
  ),
  Question(
    question: 'Como se diz "Eu gosto de pizza" em inglês?',
    options: ['I like pizza', 'I want pizza', 'I eat pizza', 'I have pizza'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: '"I like pizza" significa "Eu gosto de pizza".',
  ),
  Question(
    question: '"They are" significa "Eles são".',
    options: ['Verdadeiro', 'Falso'],
    correctIndex: 0,
    type: 'true_false',
    explanation: '"They are" é a forma correta de dizer "Eles são" em inglês.',
  ),

  // Level 4 - Numbers and Time
  Question(
    question: 'Como se diz "três" em inglês?',
    options: ['Three', 'Tree', 'Free', 'Thee'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: '"Three" é o número "três" em inglês.',
  ),
  Question(
    question: 'Complete: "It is ___ o\'clock."',
    options: ['five', 'five\'s', 'fives', 'fifth'],
    correctIndex: 0,
    type: 'fill_in_the_blank',
    explanation: 'Usamos números cardinais para dizer as horas em inglês.',
  ),
  Question(
    question: '"Twelve" significa "doze".',
    options: ['Verdadeiro', 'Falso'],
    correctIndex: 0,
    type: 'true_false',
    explanation: '"Twelve" é o número "doze" em inglês.',
  ),

  // Level 5 - Family Members
  Question(
    question: 'Como se diz "mãe" em inglês?',
    options: ['Mother', 'Father', 'Sister', 'Brother'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: '"Mother" significa "mãe" em inglês.',
  ),
  Question(
    question: 'Complete: "My ___ is a doctor."',
    options: ['father', 'fathers', 'father\'s', 'fathers\''],
    correctIndex: 0,
    type: 'fill_in_the_blank',
    explanation: '"Father" é a palavra para "pai" em inglês.',
  ),
  Question(
    question: '"Sister" significa "irmã".',
    options: ['Verdadeiro', 'Falso'],
    correctIndex: 0,
    type: 'true_false',
    explanation: '"Sister" é a palavra em inglês para "irmã".',
  ),

  // Level 6 - Food and Drinks
  Question(
    question: 'Como se diz "água" em inglês?',
    options: ['Water', 'Wine', 'Juice', 'Milk'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: '"Water" significa "água" em inglês.',
  ),
  Question(
    question: 'Complete: "I want to eat ___."',
    options: ['pizza', 'a pizza', 'pizzas', 'the pizza'],
    correctIndex: 0,
    type: 'fill_in_the_blank',
    explanation: 'Podemos usar "pizza" sem artigo neste caso.',
  ),
  Question(
    question: '"Apple" significa "maçã".',
    options: ['Verdadeiro', 'Falso'],
    correctIndex: 0,
    type: 'true_false',
    explanation: '"Apple" é a palavra em inglês para "maçã".',
  ),

  // Level 7 - Places
  Question(
    question: 'Como se diz "escola" em inglês?',
    options: ['School', 'Store', 'House', 'Park'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: '"School" significa "escola" em inglês.',
  ),
  Question(
    question: 'Complete: "I go to the ___."',
    options: ['park', 'to park', 'parking', 'parks'],
    correctIndex: 0,
    type: 'fill_in_the_blank',
    explanation: '"Park" é a palavra para "parque" em inglês.',
  ),
  Question(
    question: '"Hospital" em inglês se escreve "hospital".',
    options: ['Verdadeiro', 'Falso'],
    correctIndex: 0,
    type: 'true_false',
    explanation: 'A palavra é igual em ambas as línguas.',
  ),

  // Level 8 - Weather
  Question(
    question: 'Como se diz "está chovendo" em inglês?',
    options: ['It is raining', 'It is sunny', 'It is cold', 'It is hot'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: '"It is raining" significa "está chovendo".',
  ),
  Question(
    question: 'Complete: "The weather is ___."',
    options: ['cold', 'cold\'s', 'colds', 'colding'],
    correctIndex: 0,
    type: 'fill_in_the_blank',
    explanation: '"Cold" é o adjetivo para "frio" em inglês.',
  ),
  Question(
    question: '"Snow" significa "neve".',
    options: ['Verdadeiro', 'Falso'],
    correctIndex: 0,
    type: 'true_false',
    explanation: '"Snow" é a palavra em inglês para "neve".',
  ),

  // Level 9 - Hobbies
  Question(
    question: 'Como se diz "jogar futebol" em inglês?',
    options: ['Play football', 'Play soccer', 'Play ball', 'Play game'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: '"Play football" significa "jogar futebol" (no inglês britânico).',
  ),
  Question(
    question: 'Complete: "I like to ___ books."',
    options: ['read', 'reading', 'reads', 'readed'],
    correctIndex: 0,
    type: 'fill_in_the_blank',
    explanation: 'Após "to" usamos o verbo no infinitivo.',
  ),
  Question(
    question: '"Swimming" significa "nadar".',
    options: ['Verdadeiro', 'Falso'],
    correctIndex: 0,
    type: 'true_false',
    explanation: '"Swimming" é o gerúndio do verbo "swim" (nadar).',
  ),

  // Level 10 - Common Verbs
  Question(
    question: 'Como se diz "correr" em inglês?',
    options: ['Run', 'Walk', 'Jump', 'Dance'],
    correctIndex: 0,
    type: 'multiple_choice',
    explanation: '"Run" significa "correr" em inglês.',
  ),
  Question(
    question: 'Complete: "She ___ to dance."',
    options: ['likes', 'like', 'liking', 'liked'],
    correctIndex: 0,
    type: 'fill_in_the_blank',
    explanation: 'Com "she" usamos "likes" - terceira pessoa do singular.',
  ),
  Question(
    question: '"Sleep" significa "dormir".',
    options: ['Verdadeiro', 'Falso'],
    correctIndex: 0,
    type: 'true_false',
    explanation: '"Sleep" é o verbo "dormir" em inglês.',
  ),
];