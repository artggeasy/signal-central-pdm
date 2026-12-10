import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/professor.dart';
import '../models/curso.dart';
import '../models/agendamento.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

// Instâncias únicas dos serviços
final authServiceProvider = Provider<AuthService>((ref) => AuthService());
final firestoreServiceProvider =
    Provider<FirestoreService>((ref) => FirestoreService());

// Stream do usuário autenticado no Firebase Auth
final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authServiceProvider).authStateChanges;
});

// FutureProvider que inicializa o seed e carrega os professores
final professoresProvider = FutureProvider<List<Professor>>((ref) async {
  final firestore = ref.watch(firestoreServiceProvider);
  await firestore.popularDadosIniciais();
  return firestore.listarProfessores();
});

// FutureProvider que carrega os cursos disponíveis
final cursosProvider = FutureProvider<List<Curso>>((ref) async {
  final firestore = ref.watch(firestoreServiceProvider);
  await firestore.popularDadosIniciais();
  return firestore.listarCursos();
});

// StreamProvider com os agendamentos do aluno logado em tempo real
final agendamentosUsuarioProvider = StreamProvider<List<Agendamento>>((ref) {
  final user = ref.watch(authStateProvider).value;
  if (user == null) return Stream.value([]);
  return ref.watch(firestoreServiceProvider).streamAgendamentosAluno(user.uid);
});

final fotoUsuarioProvider = StreamProvider<String?>((ref) {
  final user = ref.watch(authStateProvider).value;
  if (user == null) return Stream.value(null);
  return ref.watch(firestoreServiceProvider).streamFotoUsuario(user.uid);
});