class Agendamento {
  final String id;
  final String alunoId;
  final String professorId;
  final String professorNome;
  final String data;
  final String horario;
  final String tipoAula; // Individual, Em Grupo, Revisão
  final String metodoPagamento; // Cartão de Crédito, Pix, Boleto
  final double total;
  final String status; // Confirmado, Concluído

  Agendamento({
    required this.id,
    required this.alunoId,
    required this.professorId,
    required this.professorNome,
    required this.data,
    required this.horario,
    required this.tipoAula,
    required this.metodoPagamento,
    required this.total,
    this.status = 'Confirmado',
  });

  factory Agendamento.fromMap(String id, Map<String, dynamic> map) {
    return Agendamento(
      id: id,
      alunoId: map['alunoId'] ?? '',
      professorId: map['professorId'] ?? '',
      professorNome: map['professorNome'] ?? '',
      data: map['data'] ?? '',
      horario: map['horario'] ?? '',
      tipoAula: map['tipoAula'] ?? 'Individual',
      metodoPagamento: map['metodoPagamento'] ?? 'Pix',
      total: (map['total'] ?? 60.0).toDouble(),
      status: map['status'] ?? 'Confirmado',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'alunoId': alunoId,
      'professorId': professorId,
      'professorNome': professorNome,
      'data': data,
      'horario': horario,
      'tipoAula': tipoAula,
      'metodoPagamento': metodoPagamento,
      'total': total,
      'status': status,
    };
  }
}