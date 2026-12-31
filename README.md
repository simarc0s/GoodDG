# 🌟 GoodDG

> **In English:** gamified English-learning app in Flutter Web, with quizzes, daily challenges, offline storage and GitHub sign-in through a Node.js proxy. Built with Abel Dias at Universidade do Algarve. The rest of this README is in Portuguese.

Uma aplicação educativa gamificada para aprendizagem de inglês, inspirada no Duolingo, focada em quizzes interativos e elementos culturais.


## 📱 Capturas de Ecrã

<table>
  <tr>
    <td><img src="screenshots/login.png" width="200" alt="Ecrã de Login"/></td>
    <td><img src="screenshots/quiz.png" width="200" alt="Ecrã de Quiz"/></td>
    <td><img src="screenshots/profile.png" width="200" alt="Ecrã de Perfil"/></td>
  </tr>
</table>

## 📖 Descrição do Projeto

**GoodDG** é uma aplicação educativa gamificada inspirada no estilo do Duolingo, com o objetivo de ensinar vocabulário e expressões básicas em inglês, ao mesmo tempo que introduz elementos da cultura britânica e americana. Foca-se numa aprendizagem gradual através de quizzes interativos, desafios diários e recompensas por progresso.

## 👥 Público-Alvo

- Estudantes do ensino básico e secundário;
- Jovens adultos interessados em aprender inglês de forma autónoma;
- Adultos que procuram uma introdução rápida e culturalmente contextualizada à língua inglesa.

## 🚀 Instalação e Configuração

### Requisitos Prévios

- Flutter SDK ≥ 3.1.3
- Dart ≥ 2.17.0
- Node.js ≥ 14.0.0 (necessário para o servidor proxy)
- Navegador Chrome (para execução web)

### Instalação

1. Clone o repositório:
   ```bash
   git clone https://github.com/simarc0s/GoodDG.git
   ```

2. Navegue até à pasta do projeto:
   ```bash
   cd gooddg
   ```

3. Instale as dependências do Flutter:
   ```bash
   flutter pub get
   ```

4. Instale o Node.js:
   - Aceda a https://nodejs.org/en
   - Descarregue e instale a versão LTS mais recente

5. Instale as dependências do servidor proxy, na pasta que tem o `proxy_server.js`:
   ```bash
   npm install
   ```

### Execução

#### Web (Chrome)
1. Inicie o servidor proxy:
   ```bash
   cd gooddg
   node proxy_server.js
   ```
2. Num novo terminal, inicie a aplicação Flutter:
   ```bash
   cd gooddg
   flutter run -d chrome --web-port 5000
   ```

## 🎮 Utilização

### Funcionalidades Principais

#### 👤 Autenticação
- Autenticação através do GitHub
- Sistema de login seguro
- Gestão de sessões de utilizador

#### 🎯 Desafios Diários
- Participação em desafios
- Sistema de pontuação
- Notificações diárias (10:00 e 18:00)

## 🏗️ Arquitetura e Decisões Técnicas

### Estrutura de Pastas
```
lib/
├── models/           # Modelos de dados e entidades
│   ├── achievement_model.dart
│   ├── question_model.dart
│   ├── quiz_model.dart
│   └── user_profile_model.dart
├── pages/           # Interfaces de utilizador
│   ├── home_page.dart
│   ├── quiz_page.dart
│   ├── levels_page.dart
│   ├── daily_quiz_page.dart
│   ├── cultural_module_page.dart
│   └── login_page.dart
├── services/        # Lógica de negócios e integração
│   ├── auth_service.dart
│   ├── notification_service.dart
│   ├── quiz_service.dart
│   ├── user_data_service.dart
│   └── user_profile_service.dart
└── widgets/         # Componentes reutilizáveis
```

### Gestão de Estado e Dados

O projeto utiliza uma abordagem híbrida para gestão de estado e dados:

1. **Provider**: 
- Utilizado para gerenciamento de estado global e injeção de dependências
- Permite atualizações eficientes da UI
- Facilita o compartilhamento de estado entre widgets

2. **Hive**:
- Base de dados local NoSQL
- Armazena dados offline (quizzes, perfil do utilizador, progresso)
- Adapters registrados para:
  - `QuestionAdapter`
  - `QuizAdapter`
  - `UserProfileAdapter`

3. **Secure Storage**:
- Armazenamento seguro para dados sensíveis
- Utilizado principalmente para tokens de autenticação

### Fluxo de Dados
O fluxo de dados na aplicação segue uma estrutura em camadas:
1. A camada de UI interage com o Provider para gestão de estado
2. O Provider comunica com os Services para operações de dados
3. Os Services interagem com:
   - Hive para armazenamento local
   - Secure Storage para dados sensíveis
   - APIs externas para dados remotos

### Tecnologias e Frameworks

1. **Core Framework**:
- Flutter SDK: Framework principal para desenvolvimento multiplataforma
- Dart: Linguagem de programação

2. **Gerenciamento de Estado e Dados**:
- `provider: ^6.1.1`: Gerenciamento de estado
- `hive: ^2.2.3`: Base de dados local
- `hive_flutter: ^1.1.0`: Integração Hive com Flutter

3. **Autenticação e Segurança**:
- `oauth2_client: ^3.2.1`: Autenticação OAuth2 com GitHub
- `flutter_secure_storage: ^9.0.0`: Armazenamento seguro

4. **Notificações e Agendamento**:
- `flutter_local_notifications: ^16.3.2`: Sistema de notificações
- `timezone: ^0.9.2`: Suporte a fusos horários

5. **Backend e Proxy**:
- `express: ^4.18.2`: Servidor proxy Node.js

### Arquitetura Frontend/Backend

A aplicação é dividida em duas partes principais:

1. **Frontend (Flutter Web)**
- Componentes de UI para interação com o utilizador
- Gerenciamento de estado local e global
- Armazenamento local para dados offline

2. **Backend (Node.js)**
- Servidor proxy para autenticação segura
- Integração com GitHub OAuth


## 📝 Reflexão e Aprendizagens

### Desafios Técnicos e Soluções Implementadas

1. **Autenticação OAuth e Segurança**
   - **Desafio:** Implementar autenticação segura com GitHub OAuth mantendo tokens e dados sensíveis protegidos.
   - **Solução:** Desenvolvimento de um servidor proxy Node.js para gerenciar tokens de forma segura, utilizando `oauth2_client` para o fluxo de autenticação e `flutter_secure_storage` para armazenamento seguro de tokens.
   - **Resultado:** Sistema de autenticação robusto com gestão segura de tokens e dados do utilizador.

2. **Sistema de Notificações e Agendamento**
   - **Desafio:** Criar um sistema de notificações confiável para lembretes diários que funcionasse em ambiente web.
   - **Solução:** Utilização do `flutter_local_notifications` com suporte a web, implementando agendamento baseado em timezone com o pacote `timezone`.
   - **Resultado:** Notificações diárias funcionais às 10:00 e 18:00, melhorando o engajamento dos utilizador.

3. **Persistência de Dados e Estado**
   - **Desafio:** Gerenciar dados offline e estado da aplicação de forma eficiente.
   - **Solução:** Implementação do Hive para armazenamento local com adapters customizados (`QuestionAdapter`, `QuizAdapter`, `UserProfileAdapter`) e Provider para gestão de estado.
   - **Resultado:** Aplicação funcional offline com sincronização eficiente de dados.

### Competências Adquiridas

- Desenvolvimento Full-Stack (Flutter Web + Node.js)
- Implementação de autenticação OAuth
- Gestão de estado com Provider
- Armazenamento local com Hive
- Sistema de notificações web
- Integração com APIs externas
- Práticas de segurança em aplicações web

### Melhorias Futuras e Roadmap

| **Prioridade** | **Funcionalidade**              | **Descrição**                                                | **Complexidade** | **Impacto** |
|----------------|----------------------------------|-------------------------------------------------------------|-----------------|-------------|
| Alta           | Modo "Sobrevivência"            | Quiz sem vidas com reinício ao errar                        | Média           | ⭐⭐⭐⭐     |
| Média          | Integração com Redes Sociais    | Compartilhamento de conquistas no Instagram                 | Alta            | ⭐⭐⭐⭐     |
| Alta           | Geração Dinâmica de Perguntas   | Integração com Python para geração automática de questões   | Alta            | ⭐⭐⭐⭐⭐    |
| Média          | Expansão do Módulo Cultural     | Mais conteúdo sobre países de língua inglesa               | Média           | ⭐⭐⭐       |
| Baixa          | Melhorias UI/UX                 | Refinamento visual e experiência do utilizador                 | Baixa           | ⭐⭐         |

### Análise Crítica

**Pontos Fortes:**
- Implementação bem-sucedida de autenticação OAuth com GitHub
- Sistema robusto de notificações web
- Armazenamento local eficiente com Hive
- Módulo cultural expandido além do planeado
- Arquitetura modular e bem organizada

**Áreas de Melhoria:**
- Algumas funcionalidades planeadas não foram implementadas (modo sobrevivência, compartilhamento social)
- A geração dinâmica de perguntas poderia trazer mais variedade ao conteúdo
- O design da UI poderia ser mais sofisticado
- Falta de testes automatizados
- Documentação do código poderia ser mais detalhada

**Aprendizagens para Projetos Futuros:**
- Planear escopo mais realista considerando restrições de tempo
- Priorizar funcionalidades core antes de recursos adicionais
- Investir mais tempo em testes e documentação desde o início

- Manter foco na qualidade do código e boas práticas

Esta experiência de desenvolvimento proporcionou uma compreensão profunda do desenvolvimento full-stack com Flutter e Node.js, além de práticas importantes de segurança e gestão de dados. As dificuldades encontradas e soluções implementadas contribuíram significativamente para nosso crescimento como desenvolvedores.

## ✍️ Autores e Reconhecimentos

### Autores


- **Nome:** Simão Marcos
- **Número de Aluno:** 85489
- **Email Institucional:** a85489@ualg.pt
- **GitHub:** [@simarc0s](https://github.com/simarc0s)

---

- **Nome:** Abel Dias
- **Número de Aluno:** 84809
- **Email Institucional:** a84809@ualg.pt
- **GitHub:** [@AbelFDias](https://github.com/AbelFDias)

**Curso:** Licenciatura em Engenharia de Sistemas e Tecnologias Informáticas
**Instituição:** Universidade do Algarve (UALG)
**Unidade Curricular:** Computação Móvel
**Ano Letivo:** 2023/2024

### Agradecimentos

- **Prof. Jaime Martins** - Pela orientação e acompanhamento ao longo do desenvolvimento do projeto.
- **Flutter Community** - Pelos recursos, documentação e exemplos que foram fundamentais para o desenvolvimento.
- **GitHub** - Pela disponibilização da API de OAuth e documentação detalhada.
- **Duolingo** - Pela inspiração no design e mecânicas de gamificação.
- **Ricardo Guilherme** - Por ser a inspiração para o nome do projeto, baseado no seu _username_ "badDG", tal como a sua constante presença nos nossos corações.

### Licença

Este projeto está licenciado sob a Licença MIT - consulte o ficheiro [LICENSE](LICENSE) para mais detalhes.

### Referências e Recursos

#### Documentação Oficial
- [Flutter Documentation](https://docs.flutter.dev) - Documentação oficial do Flutter
- [Node.js Documentation](https://nodejs.org/en/docs/) - Documentação do Node.js
- [GitHub OAuth Documentation](https://docs.github.com/en/developers/apps/building-oauth-apps) - Guia de implementação OAuth

#### Pacotes e Bibliotecas
- [oauth2_client](https://pub.dev/packages/oauth2_client) - Autenticação OAuth2
- [flutter_local_notifications](https://pub.dev/packages/flutter_local_notifications) - Sistema de notificações
- [hive](https://pub.dev/packages/hive) - Base de dados local
- [provider](https://pub.dev/packages/provider) - Gestão de estado

#### Tutoriais e Artigos
- [Flutter Web: A Complete Guide](https://flutter.dev/docs/get-started/web) - Guia de desenvolvimento web
- [OAuth 2.0 with Flutter](https://medium.com/@sokrato/oauth-2-0-with-flutter-and-nodejs-1a811388c5cc) - Tutorial de implementação OAuth
- [Hive Database Flutter Tutorial](https://www.youtube.com/watch?v=R1GSrrItqUs) - Tutorial sobre Hive

#### Ferramentas
- [Visual Studio Code](https://code.visualstudio.com/) - IDE principal
- [Flutter DevTools](https://flutter.dev/docs/development/tools/devtools) - Ferramentas de desenvolvimento
