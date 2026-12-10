# Signal Central — Plataforma de Ensino de Libras (MVP)

Aplicativo mobile e web desenvolvido em **Flutter** com **Firebase** (Authentication e Cloud Firestore) e **Riverpod**, projetado para conectar alunos e professores/intérpretes de **Libras (Língua Brasileira de Sinais)** em um fluxo completo de aprendizado, agendamento e aula ao vivo.

---

## Funcionalidades Implementadas

* **Autenticação Completa:** Cadastro e login com e-mail e senha via Firebase Authentication, com validação de formulário (`Form`) e tratamento de exceções.
* **Tela de Início Dinâmica e Perfil do Aluno:** Saudação personalizada, acompanhamento de progresso, Dica do Dia, carrossel de professores com fotos reais, catálogo de cursos carregados do Cloud Firestore e opção na aba *Perfil* para o aluno adicionar ou remover sua foto (`fotoUrl`).
* **Perfil do Professor:** Visualização de especialidade, nota, selos de experiência, biografia expansível (*Ver mais / Ver menos*) e seleção interativa de dias e horários disponíveis.
* **Agendamento em Tempo Real:** Escolha de modalidade (*Individual*, *Em Grupo*, *Revisão*), método de pagamento (*Cartão de Crédito*, *Pix*, *Boleto*), cálculo automático do total e gravação instantânea no Firestore.
* **Aula ao Vivo Interativa (Vídeo com Áudio + Câmera Real):** Reprodução de vídeo local da aula do professor (`video_player`) com controle de som, botão de levantar a mão e integração com a **câmera do dispositivo** (`camera`) na miniatura *"VOCÊ"*.
* **Avaliação Pós-Aula:** Sistema de 1 a 5 estrelas, seleção de tags de elogio, comentário opcional e atualização automática do status da aula para *Concluído* na aba *Aulas*.

---

## Tecnologias e Organização do Projeto

* **Framework e Linguagem:** Flutter & Dart (com *Sound Null Safety*)
* **Gerenciamento de Estado:** `flutter_riverpod` (`ProviderScope`, `FutureProvider`, `StreamProvider`)
* **Back-end e Banco de Dados:** Firebase Authentication & Cloud Firestore
* **Recursos Nativos e Mídia:** `camera`, `video_player` e `google_fonts` (v8.2.1)

```text
signal_central/
├── assets/
│   ├── images/                       # Fotos dos professores (clesivane.jpeg, luis_fernando.jpeg)
│   └── videos/
│       └── aula_libras.mp4           # Vídeo local reproduzido na Aula ao Vivo
├── lib/
│   ├── main.dart                     # Inicialização do Firebase, ProviderScope e rotas
│   ├── firebase_options.dart         # Configuração gerada pelo FlutterFire CLI
│   ├── theme/app_theme.dart          # Sistema visual "The Clarified Path"
│   ├── models/                       # Entidades de domínio com Null Safety
│   ├── services/                     # Comunicação assíncrona com Firebase Auth e Firestore
│   ├── providers/app_providers.dart  # Provedores globais reativos (Riverpod)
│   ├── widgets/avatar_usuario.dart   # Componente reutilizável de avatar com fallback
│   └── screens/                      # Telas do fluxo completo
├── docs/                             # Documentação técnica e roteiro de apresentação
└── README.md                         # Guia de instalação, Android Studio e build APK
```

---

## Guia Completo: Como Baixar o Android Studio, Rodar no Celular e Exportar o APK

Como a **Aula ao Vivo** utiliza a câmera do dispositivo para exibir a imagem do aluno na miniatura *"VOCÊ"*, se o seu computador não possuir webcam, você pode testar e apresentar diretamente em um smartphone **Android** seguindo os passos abaixo desde o zero.

### Passo 1: Instalar os Pré-requisitos no Computador
1. **Git:** Baixe e instale em [git-scm.com](https://git-scm.com).
2. **Flutter SDK:** Baixe o pacote do Flutter para o seu sistema em [docs.flutter.dev](https://docs.flutter.dev/get-started/install), extraia (ex.: em `C:\flutter`) e adicione `C:\flutter\bin` à variável de ambiente `PATH`.
3. **Android Studio (obrigatório para compilar para Android):**
   * Baixe e instale o [Android Studio](https://developer.android.com/studio).
   * Ao abrir o Android Studio pela primeira vez, siga o assistente padrão (*Standard*) para baixar o **Android SDK** e o **Android Emulator**.

### Passo 2: Configurar o Android SDK e Aceitar as Licenças
Caso apareça o aviso `No Android SDK found` ao rodar comandos do Flutter:
1. Abra o **Android Studio** → clique em **More Actions** (ou **Customize**) → **SDK Manager**.
2. Na aba **SDK Platforms**, marque a versão mais recente do Android (ex.: Android 14 ou 15) e clique em **Apply**.
3. Na aba **SDK Tools**, marque:
   * **Android SDK Build-Tools**
   * **Android SDK Command-line Tools (latest)**
   * **Android SDK Platform-Tools**
   Clique em **Apply** e aguarde a instalação.
4. Copie o caminho exibido no campo **Android SDK Location** no topo da janela (no Windows, geralmente `C:\Users\SEU_USUARIO\AppData\Local\Android\Sdk`).
5. Abra o terminal e execute os dois comandos abaixo:
   ```bash
   flutter config --android-sdk "C:\Users\SEU_USUARIO\AppData\Local\Android\Sdk"
   flutter doctor --android-licenses
   ```
   *(Digite `y` e pressione Enter para aceitar todas as licenças).*
6. Rode `flutter doctor` para confirmar que o item **Android toolchain** está com o visto verde (`[✓]`).

### Passo 3: Clonar o Repositório e Baixar os Pacotes
No terminal, escolha uma pasta e execute:
```bash
git clone https://github.com/SEU_USUARIO/signal-central-pdm.git
cd signal-central-pdm
flutter pub get
```

### Passo 4: Conferir a Permissão de Câmera no Android
Abra o arquivo `android/app/src/main/AndroidManifest.xml` e verifique se a permissão de câmera está declarada logo acima da tag `<application`:
```xml
<uses-permission android:name="android.permission.CAMERA" />
```

### Passo 5: Rodar no Celular Android ou Exportar o Instalador (`.apk`)
* **Opção A — Testar direto no celular Android via cabo USB:**
  1. No celular Android, vá em **Configurações → Sobre o telefone** e toque 7 vezes em **Número da versão** para ativar as *Opções do desenvolvedor*.
  2. Entre em **Opções do desenvolvedor** e ative a **Depuração USB**.
  3. Conecte o celular ao PC via cabo USB, aceite a autorização na tela do telefone e execute no terminal:
     ```bash
     flutter run
     ```
* **Opção B — Gerar o arquivo `.apk` para enviar e instalar em qualquer Android:**
  ```bash
  flutter build apk --release
  ```
  O instalador pronto será gerado em:
  `build/app/outputs/flutter-apk/app-release.apk`
  Basta enviar esse arquivo para o celular (via cabo USB, Google Drive ou WhatsApp) e instalar para testar o app completo com a câmera frontal ativa.

* **Opção C — Rodar no navegador Google Chrome (caso queira testar apenas a interface sem câmera):**
  ```bash
  flutter run -d chrome
  ```

---

## Como Atualizar Este Repositório no GitHub

Sempre que fizer alterações no código ou na documentação:
```bash
git add .
git commit -m "descricao clara da alteracao"
git push origin main
```

---

## Documentação para Estudos e Apresentação
O documento técnico completo com a arquitetura, modelagem do Cloud Firestore, funcionamento do Firebase Auth e o roteiro de apresentação de 20 minutos está disponível na pasta [`docs/`](docs/).