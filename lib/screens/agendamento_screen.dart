import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/agendamento.dart';
import '../models/professor.dart';
import '../providers/app_providers.dart';
import '../theme/app_theme.dart';

class AgendamentoScreen extends ConsumerStatefulWidget {
  final Professor professor;
  final String data;
  final String horario;

  const AgendamentoScreen({
    super.key,
    required this.professor,
    required this.data,
    required this.horario,
  });

  @override
  ConsumerState<AgendamentoScreen> createState() => _AgendamentoScreenState();
}

class _AgendamentoScreenState extends ConsumerState<AgendamentoScreen> {
  int _tipoSelecionado = 0;
  String _metodoPagamento = 'Cartão de Crédito';
  bool _salvando = false;

  final List _tiposAula = [
    {
      'nome': 'Individual',
      'desc': '60 min de foco total',
      'preco': 60.0,
    },
    {
      'nome': 'Em Grupo',
      'desc': '90 min de interação',
      'preco': 45.0,
    },
    {
      'nome': 'Revisão',
      'desc': '30 min intensivos',
      'preco': 35.0,
    },
  ];

  final List _metodos = [
    {
      'nome': 'Cartão de Crédito',
      'detalhe': '•••• 4432',
      'icone': Icons.credit_card,
    },
    {
      'nome': 'Pix',
      'detalhe': 'Processamento Instantâneo',
      'icone': Icons.pix,
    },
    {
      'nome': 'Boleto',
      'detalhe': 'Até 3 dias úteis',
      'icone': Icons.receipt_long,
    },
  ];

  Future<void> _confirmarAgendamento() async {
    final user = ref.read(authStateProvider).value;
    if (user == null) return;

    setState(() => _salvando = true);
    try {
      final tipo = _tiposAula[_tipoSelecionado];
      final novoAgendamento = Agendamento(
        id: '',
        alunoId: user.uid,
        professorId: widget.professor.id,
        professorNome: widget.professor.nome,
        data: widget.data,
        horario: widget.horario,
        tipoAula: tipo['nome'] as String,
        metodoPagamento: _metodoPagamento,
        total: tipo['preco'] as double,
      );

      final idCriado = await ref
          .read(firestoreServiceProvider)
          .criarAgendamento(novoAgendamento);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Aula agendada com sucesso!'),
          backgroundColor: AppTheme.success,
        ),
      );

      // Vai direto para a Aula ao Vivo simulada (ou volta para o início)
      final agendamentoSalvo = Agendamento(
        id: idCriado,
        alunoId: novoAgendamento.alunoId,
        professorId: novoAgendamento.professorId,
        professorNome: novoAgendamento.professorNome,
        data: novoAgendamento.data,
        horario: novoAgendamento.horario,
        tipoAula: novoAgendamento.tipoAula,
        metodoPagamento: novoAgendamento.metodoPagamento,
        total: novoAgendamento.total,
      );

      Navigator.pushReplacementNamed(
        context,
        '/aula-ao-vivo',
        arguments: agendamentoSalvo,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao salvar agendamento: $e')),
      );
    } finally {
      if (mounted) setState(() => _salvando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tipoAtual = _tiposAula[_tipoSelecionado];
    final precoAtual = tipoAtual['preco'] as double;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agendamento de Aula'),
        backgroundColor: AppTheme.surface,
        foregroundColor: AppTheme.onSurface,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Resumo Professor
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: AppTheme.surfaceContainerLow,
                    child: const Icon(
                      Icons.person,
                      color: AppTheme.primary,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.professor.nome,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          widget.professor.titulo,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Horário Escolhido
            Row(
              children: [
                const Icon(Icons.calendar_today,
                    size: 18, color: AppTheme.primary),
                const SizedBox(width: 8),
                Text(
                  'Horário Escolhido',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.data,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        widget.horario,
                        style: const TextStyle(
                          color: AppTheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Alterar'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Tipo de Aula
            Row(
              children: [
                const Icon(Icons.school_outlined,
                    size: 18, color: AppTheme.primary),
                const SizedBox(width: 8),
                Text(
                  'Tipo de Aula',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...List.generate(_tiposAula.length, (index) {
              final item = _tiposAula[index];
              final selecionado = _tipoSelecionado == index;
              return GestureDetector(
                onTap: () => setState(() => _tipoSelecionado = index),
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(24),
                    border: selecionado
                        ? Border.all(color: AppTheme.primary, width: 2)
                        : null,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['nome'] as String,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            item['desc'] as String,
                            style: const TextStyle(fontSize: 12),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'R\$ ${(item['preco'] as double).toStringAsFixed(2).replaceAll('.', ',')}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primary,
                            ),
                          ),
                        ],
                      ),
                      if (selecionado)
                        const Icon(Icons.check_circle, color: AppTheme.primary),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),

            // Método de Pagamento
            Row(
              children: [
                const Icon(Icons.account_balance_wallet_outlined,
                    size: 18, color: AppTheme.primary),
                const SizedBox(width: 8),
                Text(
                  'Método de Pagamento',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 10),
            ..._metodos.map((m) {
              final nome = m['nome'] as String;
              final selecionado = _metodoPagamento == nome;
              return GestureDetector(
                onTap: () => setState(() => _metodoPagamento = nome),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        selecionado
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        color: AppTheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Icon(m['icone'] as IconData, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          nome,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      Text(
                        m['detalhe'] as String,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),

            // Resumo de Valores
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Aula ${tipoAtual['nome']}'),
                      Text(
                        'R\$ ${precoAtual.toStringAsFixed(2).replaceAll('.', ',')}',
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Taxa de Serviço'),
                      Text('R\$ 0,00'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(
                        'R\$ ${precoAtual.toStringAsFixed(2).replaceAll('.', ',')}',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(color: AppTheme.primary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Botão Confirmar Agendamento
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _salvando ? null : _confirmarAgendamento,
                icon: const Icon(Icons.lock_outline),
                label: _salvando
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Confirmar Agendamento',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}