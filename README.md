# GoodDG - Inglês

## 📖 Descrição do Projeto

**GoodDG** é uma aplicação educativa gamificada inspirada no estilo do Duolingo, com o objetivo de ensinar vocabulário e expressões básicas em inglês, ao mesmo tempo que introduz elementos da cultura britânica e americana. Foca-se numa aprendizagem gradual através de quizzes interativos, desafios diários e recompensas por progresso.

## 👥 Público-Alvo

- Estudantes do ensino básico e secundário;
- Jovens adultos interessados em aprender inglês de forma autónoma;
- Adultos que procuram uma introdução rápida e culturalmente contextualizada à língua inglesa.

## ✨ Funcionalidades Principais

- 📚 **Quizzes Interativos**: perguntas de escolha múltipla sobre vocabulário, gramática e cultura.
- 🎯 **Sistema de Níveis**: desbloqueio progressivo de níveis com base no desempenho.
- 🔔 **Desafios Diários**: incentivo ao uso frequente com notificações e objetivos diários.
- 🏆 **Sistema de Pontuação e Recompensas**: pontos, medalhas e estatísticas de progresso.
- 🌐 **Módulo de Cultura**: curiosidades e factos sobre países de língua inglesa.
- 👤 **Autenticação de Utilizador**: início de sessão e progresso personalizado (OAuth2).

## ✨ Funcionalidades Secundárias

- 🔄 **Modo "Sobrevivência"**: Quiz sem vidas – errou, volta ao início!
- 📢 **Uso de Redes Sociais**: Permitir postar conquistas no Instagram.

## 💻 Tecnologias Utilizadas

- **Flutter** e **Dart** para o desenvolvimento da aplicação.
- **Provider** para a gestão de estado.
- **Hive** para persistência local de dados (progresso, preferências).
- **flutter_local_notifications** para notificações locais.
- **Firebase Authentication** para autenticação de utilizadores (email/password, Google, Facebook, etc.).
- Possível integração futura com **Python** para geração dinâmica de perguntas (opcional).

## 🗓️ Cronograma Simples

| Semana | Tarefa Principal                          |
|--------|-------------------------------------------|
| 1      | Definição da arquitetura e UI base        |
| 2      | Implementação de quizzes e sistema de níveis |
| 3      | Adição de desafios diários e notificações |
| 4      | Integração do Firebase Authentication     |
| 5      | Testes em diferentes dispositivos e ajustes |
| 6      | Finalização do README e preparação entrega |

## ⚠️ Desafios Técnicos Previstos

- Criar uma estrutura de dados flexível para os quizzes e níveis.
- Implementar autenticação segura com Firebase.
- Sincronizar progresso com Firebase e persistência local.
- Garantir compatibilidade e bom desempenho em diferentes dispositivos (móvel e desktop).
- Implementar lógica de pontuação e desafios de forma modular e escalável.
- Otimizar a gestão de estado entre páginas.

---

## 🧩 Como Cumpre os Requisitos Técnicos

### 🧭 Múltiplos Ecrãs/Páginas
Inclui pelo menos 3 ecrãs:
- Início/Login (Firebase Auth UI)
- Níveis/Progresso
- Quiz
(+ opcional: Ecrã de Cultura)

### 💾 Persistência de Dados
- Firebase Authentication para dados de utilizador
- Hive para armazenar progresso e preferências localmente

### ✔️ Requisitos Técnicos Mínimos

#### Interface de Utilizador
- Design responsivo
- Uso de widgets essenciais (`AppBar`, `Scaffold`, `ListView`, etc.)

#### Gestão de Estado
- Com `Provider`, separando UI da lógica de negócio

#### Persistência de Dados
- Firebase Authentication para autenticação
- Hive para dados locais

#### Funcionalidades Diferenciadoras
- ✅ Autenticação com Firebase (múltiplos providers)
- ✅ Notificações diárias (`flutter_local_notifications`)
- ✅ Módulo de cultura
- ✅ Gamificação com pontos, recompensas e progresso

---