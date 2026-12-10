import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/usuario.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<Usuario?> cadastrar({
    required String nome,
    required String email,
    required String senha,
  }) async {
    final credencial = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: senha.trim(),
    );

    final user = credencial.user;
    if (user != null) {
      await user.updateDisplayName(nome.trim());
      final novoUsuario = Usuario(
        id: user.uid,
        nome: nome.trim(),
        email: email.trim(),
      );
      await _db.collection('usuarios').doc(user.uid).set(novoUsuario.toMap());
      return novoUsuario;
    }
    return null;
  }

  Future<Usuario?> entrar({
    required String email,
    required String senha,
  }) async {
    final credencial = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: senha.trim(),
    );

    final user = credencial.user;
    if (user != null) {
      final doc = await _db.collection('usuarios').doc(user.uid).get();
      if (doc.exists && doc.data() != null) {
        return Usuario.fromMap(user.uid, doc.data()!);
      }
      return Usuario(
        id: user.uid,
        nome: user.displayName ?? 'Estudante',
        email: user.email ?? email,
      );
    }
    return null;
  }

  Future<void> sair() async {
    await _auth.signOut();
  }
}