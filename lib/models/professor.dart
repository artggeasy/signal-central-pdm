class Professor {
  final String id;
  final String nome;
  final String titulo;
  final String bio;
  final String? fotoUrl;
  final double nota;
  final String nivel;
  final int anosExperiencia;
  final double precoAula;
  final List<String> horariosDisponiveis;

  Professor({
    required this.id,
    required this.nome,
    required this.titulo,
    required this.bio,
    this.fotoUrl,
    required this.nota,
    required this.nivel,
    required this.anosExperiencia,
    required this.precoAula,
    required this.horariosDisponiveis,
  });

  factory Professor.fromMap(String id, Map<String, dynamic> map) {
    return Professor(
      id: id,
      nome: map['nome'] ?? '',
      titulo: map['titulo'] ?? '',
      bio: map['bio'] ?? '',
      fotoUrl: map['fotoUrl'],
      nota: (map['nota'] ?? 5.0).toDouble(),
      nivel: map['nivel'] ?? 'Fluente em Libras',
      anosExperiencia: map['anosExperiencia'] ?? 1,
      precoAula: (map['precoAula'] ?? 60.0).toDouble(),
      horariosDisponiveis: List<String>.from(map['horariosDisponiveis'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nome': nome,
      'titulo': titulo,
      'bio': bio,
      'fotoUrl': fotoUrl,
      'nota': nota,
      'nivel': nivel,
      'anosExperiencia': anosExperiencia,
      'precoAula': precoAula,
      'horariosDisponiveis': horariosDisponiveis,
    };
  }
}