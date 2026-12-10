import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/agendamento.dart';
import '../models/avaliacao.dart';
import '../providers/app_providers.dart';
import '../theme/app_theme.dart';
import '../widgets/avatar_usuario.dart';

class AvaliarAulaScreen extends ConsumerStatefulWidget {
  final Agendamento agendamento;

  const AvaliarAulaScreen({super.key, required this.agendamento});

  @override
  ConsumerState<AvaliarAulaScreen> createState() => _AvaliarAulaScreenState();
}

class _AvaliarAulaScreenState extends ConsumerState<AvaliarAulaScreen> {
  int _estrelas = 4;
  final Set<String> _tagsSelecionadas = {'Muito paciente'};
  final _comentarioController = TextEditingController();
  bool _enviando = false;

  final List<String> _opcoesTags = [
    'Didática excelente',
    'Boa conexão',
    'Muito paciente',
    'Material de apoio',
    'Domínio do tema',
    'Pontualidade',
  ];

  @override
  void dispose() {
    _comentarioController.dispose();
    super.dispose();
  }

  Future<void> _enviarAvaliacao() async {
    setState(() => _enviando = true);
    try {
      final avaliacao = Avaliacao(
        id: '',
        agendamentoId: widget.agendamento.id,
        professorId: widget.agendamento.professorId,
        nota: _estrelas,
        tags: _tagsSelecionadas.toList(),
        comentario: _comentarioController.text.trim().isEmpty
            ? null
            : _comentarioController.text.trim(),
      );

      await ref.read(firestoreServiceProvider).enviarAvaliacao(avaliacao);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Avaliação enviada! Obrigado pelo feedback.'),
          backgroundColor: AppTheme.success,
        ),
      );
      Navigator.popUntil(context, ModalRoute.withName('/home'));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao enviar avaliação: $e')),
      );
    } finally {
      if (mounted) setState(() => _enviando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Busca a foto do professor carregado pelo Riverpod
    final professores = ref.watch(professoresProvider).value ?? [];
    String? fotoProfessor;
    for (final p in professores) {
      if (p.id == widget.agendamento.professorId) {
        fotoProfessor = p.fotoUrl;
        break;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Avalie sua Aula'),
        backgroundColor: AppTheme.surface,
        foregroundColor: AppTheme.onSurface,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Card Professor com AvatarUsuario
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  AvatarUsuario(
                    fotoUrl: fotoProfessor,
                    nome: widget.agendamento.professorNome,
                    raio: 30,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'PROFESSOR',
                          style: TextStyle(
                            color: AppTheme.primary,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          widget.agendamento.professorNome,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(
                          '${widget.agendamento.data} • ${widget.agendamento.horario}',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Text(
              'Como foi sua experiência?',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Sua nota ajuda ${widget.agendamento.professorNome} a evoluir.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),

            // 5 Estrelas Interativas
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final estrelaIndex = index + 1;
                return IconButton(
                  iconSize: 40,
                  onPressed: () => setState(() => _estrelas = estrelaIndex),
                  icon: Icon(
                    Icons.star_rounded,
                    color: estrelaIndex <= _estrelas
                        ? AppTheme.secondaryContainer
                        : AppTheme.surfaceContainerHigh,
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'O que você mais gostou?',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: 12),

            // Chips de Elogio
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _opcoesTags.map((tag) {
                final selecionada = _tagsSelecionadas.contains(tag);
                return FilterChip(
                  label: Text(tag),
                  selected: selecionada,
                  selectedColor: AppTheme.secondaryContainer,
                  backgroundColor: AppTheme.surfaceContainerHigh,
                  showCheckmark: false,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: selecionada
                        ? AppTheme.onSecondaryContainer
                        : AppTheme.onSurface,
                  ),
                  onSelected: (ativo) {
                    setState(() {
                      if (ativo) {
                        _tagsSelecionadas.add(tag);
                      } else {
                        _tagsSelecionadas.remove(tag);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Algum comentário adicional?',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _comentarioController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Escreva aqui sobre sua aula...',
              ),
            ),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _enviando ? null : _enviarAvaliacao,
                icon: const Icon(Icons.send_rounded),
                label: _enviando
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Enviar Avaliação',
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