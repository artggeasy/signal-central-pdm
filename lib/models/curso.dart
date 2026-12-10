class Curso {
  final String id;
  final String titulo;
  final String descricao;
  final int horas;
  final double nota;
  final int numAvaliacoes;

  Curso({
    required this.id,
    required this.titulo,
    required this.descricao,
    required this.horas,
    required this.nota,
    required this.numAvaliacoes,
  });

  factory Curso.fromMap(String id, Map<String, dynamic> map) {
    return Curso(
      id: id,
      titulo: map['titulo'] ?? '',
      descricao: map['descricao'] ?? '',
      horas: map['horas'] ?? 20,
      nota: (map['nota'] ?? 4.8).toDouble(),
      numAvaliacoes: map['numAvaliacoes'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'titulo': titulo,
      'descricao': descricao,
      'horas': horas,
      'nota': nota,
      'numAvaliacoes': numAvaliacoes,
    };
  }
}