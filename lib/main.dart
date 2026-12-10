import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'theme/app_theme.dart';
import 'models/professor.dart';
import 'models/agendamento.dart';
import 'screens/login_screen.dart';
import 'screens/main_nav_screen.dart';
import 'screens/perfil_professor_screen.dart';
import 'screens/agendamento_screen.dart';
import 'screens/aula_ao_vivo_screen.dart';
import 'screens/avaliar_aula_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ProviderScope(child: SignalCentralApp()));
}

class SignalCentralApp extends StatelessWidget {
  const SignalCentralApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Signal Central',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const MainNavScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/perfil-professor') {
          final professor = settings.arguments as Professor;
          return MaterialPageRoute(
            builder: (_) => PerfilProfessorScreen(professor: professor),
          );
        }
        if (settings.name == '/agendamento') {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (_) => AgendamentoScreen(
              professor: args['professor'] as Professor,
              data: args['data'] as String,
              horario: args['horario'] as String,
            ),
          );
        }
        if (settings.name == '/aula-ao-vivo') {
          final agendamento = settings.arguments as Agendamento;
          return MaterialPageRoute(
            builder: (_) => AulaAoVivoScreen(agendamento: agendamento),
          );
        }
        if (settings.name == '/avaliar-aula') {
          final agendamento = settings.arguments as Agendamento;
          return MaterialPageRoute(
            builder: (_) => AvaliarAulaScreen(agendamento: agendamento),
          );
        }
        return null;
      },
    );
  }
}