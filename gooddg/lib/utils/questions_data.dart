import '../models/question_model.dart';

final List<Question> sampleQuestions = [
  // Level 1 - Basic Greetings and Simple Words
  Question(
    text: 'Como se diz "Olá" em inglês?',
    options: ['Hello', 'Goodbye', 'Thanks', 'Please'],
    correctOptionIndex: 0,
    explanation: '"Hello" é a forma mais comum de dizer "Olá" em inglês. É uma saudação universal que pode ser usada em qualquer momento do dia.',
  ),
  Question(
    text: 'Qual é a tradução de "Thank you"?',
    options: ['Por favor', 'Com licença', 'Obrigado', 'Desculpe'],
    correctOptionIndex: 2,
    explanation: '"Thank you" significa "Obrigado" em português. É uma expressão de gratidão muito comum e importante em inglês.',
  ),
  Question(
    text: 'Como se diz "Tchau" em inglês?',
    options: ['Hello', 'Hi', 'Good morning', 'Goodbye'],
    correctOptionIndex: 3,
    explanation: '"Goodbye" é a forma formal de dizer "Tchau" em inglês. Também pode ser usado "Bye" em situações mais informais.',
  ),

  // Level 2 - Basic Animals and Colors
  Question(
    text: 'Como se diz "cão" em inglês?',
    options: ['Cat', 'Dog', 'Bird', 'Fish'],
    correctOptionIndex: 1,
    explanation: '"Dog" é a palavra em inglês para "cão". É um dos animais de estimação mais comuns e a palavra é muito usada.',
  ),
  Question(
    text: 'Qual é a cor "blue" em português?',
    options: ['Vermelho', 'Verde', 'Azul', 'Amarelo'],
    correctOptionIndex: 2,
    explanation: '"Blue" significa "Azul" em português. É uma das cores primárias e muito comum em descrições.',
  ),
  Question(
    text: 'Como se diz "pássaro" em inglês?',
    options: ['Dog', 'Cat', 'Fish', 'Bird'],
    correctOptionIndex: 3,
    explanation: '"Bird" é a palavra em inglês para "pássaro". É um termo geral que se refere a qualquer ave.',
  ),

  // Level 3 - Simple Sentences
  Question(
    text: 'Complete: "I ___ happy"',
    options: ['is', 'am', 'are', 'be'],
    correctOptionIndex: 1,
    explanation: 'Com o pronome "I" (eu), usamos o verbo "am". A frase completa "I am happy" significa "Eu estou feliz".',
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
    explanation: '"The cat is black" significa "O gato é preto". É uma frase simples usando o verbo "to be" (is) e um adjetivo de cor.',
  ),
  Question(
    text: 'Complete: "She ___ a teacher"',
    options: ['am', 'are', 'is', 'be'],
    correctOptionIndex: 2,
    explanation: 'Com o pronome "She" (ela), usamos o verbo "is". A frase completa "She is a teacher" significa "Ela é professora".',
  ),

  // Level 4 - Numbers and Time
  Question(
    text: 'Como se diz "três" em inglês?',
    options: ['One', 'Two', 'Three', 'Four'],
    correctOptionIndex: 2,
    explanation: '"Three" é o número "três" em inglês. É um dos números básicos que você precisa conhecer.',
  ),
  Question(
    text: 'Que horas são "It\'s ten o\'clock"?',
    options: ['São 12 horas', 'São 10 horas', 'São 2 horas', 'São 8 horas'],
    correctOptionIndex: 1,
    explanation: '"It\'s ten o\'clock" significa "São 10 horas". A expressão "o\'clock" é usada para horas exatas.',
  ),
  Question(
    text: 'Como se diz "primeiro" em inglês?',
    options: ['One', 'First', 'Second', 'Third'],
    correctOptionIndex: 1,
    explanation: '"First" significa "primeiro". É um número ordinal, usado para indicar posição ou ordem.',
  ),

  // Level 5 - Family Members
  Question(
    text: 'Como se diz "mãe" em inglês?',
    options: ['Mother', 'Father', 'Sister', 'Brother'],
    correctOptionIndex: 0,
    explanation: '"Mother" significa "mãe". Também pode ser chamada informalmente de "mom" ou "mum".',
  ),
  Question(
    text: 'Complete: "My ___ is a doctor."',
    options: ['father', 'fathers', 'father\'s', 'fathers\''],
    correctOptionIndex: 0,
    explanation: 'A frase correta é "My father is a doctor" (Meu pai é médico). Não precisamos do possessivo aqui porque "my" já indica posse.',
  ),
  Question(
    text: '"Sister" significa "irmã"?',
    options: ['Verdadeiro', 'Falso'],
    correctOptionIndex: 0,
    explanation: 'Verdadeiro! "Sister" significa "irmã" em português. É um membro importante da família.',
  ),

  // Level 6 - Food and Drinks
  Question(
    text: 'Como se diz "água" em inglês?',
    options: ['Water', 'Wine', 'Juice', 'Milk'],
    correctOptionIndex: 0,
    explanation: '"Water" significa "água". É uma das palavras mais básicas e importantes em inglês.',
  ),
  Question(
    text: 'Complete: "I want to eat ___."',
    options: ['pizza', 'a pizza', 'pizzas', 'the pizza'],
    correctOptionIndex: 1,
    explanation: 'A forma correta é "I want to eat a pizza". Em inglês, geralmente usamos o artigo "a" antes de substantivos contáveis no singular.',
  ),
  Question(
    text: '"Apple" significa "maçã"?',
    options: ['Verdadeiro', 'Falso'],
    correctOptionIndex: 0,
    explanation: 'Verdadeiro! "Apple" significa "maçã". É uma das frutas mais comuns em inglês.',
  ),

  // Level 7 - Places
  Question(
    text: 'Como se diz "escola" em inglês?',
    options: ['School', 'Store', 'House', 'Park'],
    correctOptionIndex: 0,
    explanation: '"School" significa "escola". É um lugar onde as pessoas vão para aprender.',
  ),
  Question(
    text: 'Complete: "I go to the ___."',
    options: ['park', 'to park', 'parking', 'parks'],
    correctOptionIndex: 0,
    explanation: 'A frase correta é "I go to the park". Usamos "the" antes de lugares específicos.',
  ),
  Question(
    text: '"Hospital" em inglês se escreve "hospital"?',
    options: ['Verdadeiro', 'Falso'],
    correctOptionIndex: 0,
    explanation: 'Verdadeiro! "Hospital" se escreve igual em inglês e português, mas a pronúncia é diferente.',
  ),

  // Level 8 - Weather
  Question(
    text: 'Como se diz "está chovendo" em inglês?',
    options: ['It is raining', 'It is sunny', 'It is cold', 'It is hot'],
    correctOptionIndex: 0,
    explanation: '"It is raining" significa "está chovendo". Em inglês, sempre usamos "it is" para falar do tempo.',
  ),
  Question(
    text: 'Complete: "The weather is ___."',
    options: ['cold', 'cold\'s', 'colds', 'colding'],
    correctOptionIndex: 0,
    explanation: 'A forma correta é "The weather is cold". Usamos o adjetivo simples "cold" após o verbo "is".',
  ),
  Question(
    text: '"Snow" significa "neve"?',
    options: ['Verdadeiro', 'Falso'],
    correctOptionIndex: 0,
    explanation: 'Verdadeiro! "Snow" significa "neve". Pode ser usado como substantivo (a neve) ou verbo (nevar).',
  ),

  // Level 9 - Hobbies
  Question(
    text: 'Como se diz "jogar futebol" em inglês?',
    options: ['Play football', 'Play soccer', 'Play ball', 'Play game'],
    correctOptionIndex: 1,
    explanation: '"Play soccer" é a forma americana de dizer "jogar futebol". No inglês britânico, usa-se "play football".',
  ),
  Question(
    text: 'Complete: "I like to ___ books."',
    options: ['read', 'reading', 'reads', 'readed'],
    correctOptionIndex: 0,
    explanation: 'A forma correta é "I like to read books". Após "to", usamos o verbo no infinitivo.',
  ),
  Question(
    text: '"Swimming" significa "nadar"?',
    options: ['Verdadeiro', 'Falso'],
    correctOptionIndex: 0,
    explanation: 'Verdadeiro! "Swimming" é a forma -ing do verbo "swim" (nadar). Pode ser usado como substantivo ou gerúndio.',
  ),

  // Level 10 - Common Verbs
  Question(
    text: 'Como se diz "correr" em inglês?',
    options: ['Run', 'Walk', 'Jump', 'Dance'],
    correctOptionIndex: 0,
    explanation: '"Run" significa "correr". É um verbo irregular: run - ran - run.',
  ),
  Question(
    text: 'Complete: "She ___ to dance."',
    options: ['likes', 'like', 'liking', 'liked'],
    correctOptionIndex: 0,
    explanation: 'A forma correta é "She likes to dance". Com "she", o verbo precisa ter o -s no presente simples.',
  ),
  Question(
    text: '"Sleep" significa "dormir"?',
    options: ['Verdadeiro', 'Falso'],
    correctOptionIndex: 0,
    explanation: 'Verdadeiro! "Sleep" significa "dormir". É um verbo irregular: sleep - slept - slept.',
  ),
];