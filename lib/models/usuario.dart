class Usuario {
  final String id;
  final String nome;
  final String email;
  final String? fotoUrl; // Aula 06: campo opcional anulável

  Usuario({
    required this.id,
    required this.nome,
    required this.email,
    this.fotoUrl,
  });

  factory Usuario.fromMap(String id, Map<String, dynamic> map) {
    return Usuario(
      id: id,
      nome: map['nome'] ?? 'Aluno',
      email: map['email'] ?? '',
      fotoUrl: map['fotoUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nome': nome,
      'email': email,
      'fotoUrl': fotoUrl,
    };
  }
}