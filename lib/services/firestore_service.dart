import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/professor.dart';
import '../models/curso.dart';
import '../models/agendamento.dart';
import '../models/avaliacao.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Popula professores e cursos no Firestore caso ainda não existam
  Future<void> popularDadosIniciais() async {
    final profSnap = await _db.collection('professores').limit(1).get();
    if (profSnap.docs.isEmpty) {
      await _db.collection('professores').doc('prof_clesivane').set({
        'nome': 'Professora Clesivane',
        'fotoUrl': 'assets/images/clesivane.jpeg',
        'titulo': 'Intérprete de Libras',
        'bio':
            'Olá! Eu sou Clesivane, uma educadora apaixonada dedicada a conectar as comunidades surda e ouvinte por meio da Libras (Língua Brasileira de Sinais). Com mais de uma década de experiência em educação bilíngue e interpretação judicial, minhas aulas são focadas na conversação natural, nas nuances culturais e no domínio técnico da língua.',
        'nota': 4.9,
        'nivel': 'Nível Avançado',
        'anosExperiencia': 10,
        'precoAula': 60.0,
        'horariosDisponiveis': [
          '08:00 AM',
          '09:30 AM',
          '11:00 AM',
          '02:00 PM',
          '04:30 PM',
          '06:00 PM',
        ],
      });

      await _db.collection('professores').doc('prof_luis').set({
        'nome': 'Luis Fernando',
        'fotoUrl': 'assets/images/luis_fernando.jpeg',
        'titulo': 'Mestre em Ed. Especial',
        'bio':
            'Especialista em didática bilíngue para iniciantes e contexto acadêmico. Aulas práticas com foco em expressão facial e gramática espacial da Libras.',
        'nota': 4.8,
        'nivel': 'Nível Acadêmico',
        'anosExperiencia': 8,
        'precoAula': 55.0,
        'horariosDisponiveis': [
          '09:00 AM',
          '10:30 AM',
          '03:00 PM',
          '05:00 PM',
        ],
      });
    }

    final cursosSnap = await _db.collection('cursos').limit(1).get();
    if (cursosSnap.docs.isEmpty) {
      await _db.collection('cursos').add({
        'titulo': 'Fundamentos da Tradução',
        'descricao': 'Aprenda as bases para se tornar um intérprete profissional.',
        'horas': 40,
        'nota': 4.9,
        'numAvaliacoes': 1200,
      });

      await _db.collection('cursos').add({
        'titulo': 'Libras para Crianças',
        'descricao': 'Didática lúdica para ensino infantil e inclusão escolar.',
        'horas': 25,
        'nota': 4.8,
        'numAvaliacoes': 850,
      });
    }
  }

  Future<List<Professor>> listarProfessores() async {
    final snapshot = await _db.collection('professores').get();
    return snapshot.docs
        .map((doc) => Professor.fromMap(doc.id, doc.data()))
        .toList();
  }

  Future<List<Curso>> listarCursos() async {
    final snapshot = await _db.collection('cursos').get();
    return snapshot.docs
        .map((doc) => Curso.fromMap(doc.id, doc.data()))
        .toList();
  }

  Future<String> criarAgendamento(Agendamento agendamento) async {
    final docRef =
        await _db.collection('agendamentos').add(agendamento.toMap());
    return docRef.id;
  }

  Stream<List<Agendamento>> streamAgendamentosAluno(String alunoId) {
    return _db
        .collection('agendamentos')
        .where('alunoId', isEqualTo: alunoId)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => Agendamento.fromMap(doc.id, doc.data()))
            .toList());
  }

  Future<void> enviarAvaliacao(Avaliacao avaliacao) async {
    await _db.collection('avaliacoes').add(avaliacao.toMap());
    await _db
        .collection('agendamentos')
        .doc(avaliacao.agendamentoId)
        .update({'status': 'Concluído'});
  }
  Future<void> atualizarFotoUsuario(String uid, String? novaFotoUrl) async {
    await _db.collection('usuarios').doc(uid).set(
      {'fotoUrl': novaFotoUrl},
      SetOptions(merge: true),
    );
  }

  Stream<String?> streamFotoUsuario(String uid) {
    return _db
        .collection('usuarios')
        .doc(uid)
        .snapshots()
        .map((doc) => doc.data()?['fotoUrl'] as String?);
  }
}