class Avaliacao {
  final String id;
  final String agendamentoId;
  final String professorId;
  final int nota; // 1 a 5 estrelas
  final List<String> tags;
  final String? comentario; // Aula 06: comentário é opcional

  Avaliacao({
    required this.id,
    required this.agendamentoId,
    required this.professorId,
    required this.nota,
    required this.tags,
    this.comentario,
  });

  Map<String, dynamic> toMap() {
    return {
      'agendamentoId': agendamentoId,
      'professorId': professorId,
      'nota': nota,
      'tags': tags,
      'comentario': comentario,
    };
  }
}