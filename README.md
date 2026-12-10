# Signal Central — Plataforma de Ensino de Libras (MVP)

Aplicativo mobile e web desenvolvido em **Flutter** com **Firebase** (Authentication e Cloud Firestore) e **Riverpod**, projetado para conectar alunos e professores/intérpretes de **Libras (Língua Brasileira de Sinais)** em um fluxo completo de aprendizado, agendamento e aula ao vivo.

---

## Funcionalidades Implementadas

* **Autenticação Completa:** Cadastro e login com e-mail e senha via Firebase Auth, com validação de formulário e tratamento de erros.
* **Tela de Início Dinâmica:** Saudação personalizada, acompanhamento de progresso, Dica do Dia, carrossel de professores e catálogo de cursos carregados do Cloud Firestore.
* **Perfil do Professor:** Visualização de experiência, avaliações, investimento por aula e seleção interativa de dias e horários disponíveis.
* **Agendamento em Tempo Real:** Escolha de modalidade (*Individual*, *Em Grupo*, *Revisão*), método de pagamento e gravação instantânea no Firestore.
* **Aula ao Vivo Simulada (Vídeo + Câmera Real):** Reprodução de vídeo da aula do professor com áudio e integração com a **câmera do dispositivo** na miniatura *"VOCÊ"*.
* **Avaliação Pós-Aula:** Sistema de 1 a 5 estrelas, seleção de tags de feedback e atualização automática do status da aula para *Concluído*.

---

## Tecnologias e Arquitetura

* **Framework:** Flutter (Dart com Null Safety)
* **Gerenciamento de Estado:** `flutter_riverpod` (`ProviderScope`, `FutureProvider`, `StreamProvider`)
* **Back-end & Banco de Dados:** Firebase Authentication & Cloud Firestore
* **Recursos Nativos e Mídia:** `camera`, `video_player` e `google_fonts`

```text
lib/
├── main.dart                         # Ponto de entrada, ProviderScope e rotas
├── firebase_options.dart             # Configuração gerada pelo FlutterFire CLI
├── theme/app_theme.dart              # Sistema visual "The Clarified Path"
├── models/                           # Entidades com Null Safety
├── services/                         # Comunicação assíncrona com Firebase
├── providers/app_providers.dart      # Estados globais reativos (Riverpod)
├── widgets/avatar_usuario.dart       # Componente reutilizável de foto/avatar
└── screens/                          # Telas do fluxo completo