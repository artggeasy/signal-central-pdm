import 'package:flutter/material.dart';
import '../models/professor.dart';
import '../theme/app_theme.dart';

class PerfilProfessorScreen extends StatefulWidget {
  final Professor professor;

  const PerfilProfessorScreen({super.key, required this.professor});

  @override
  State<PerfilProfessorScreen> createState() => _PerfilProfessorScreenState();
}

class _PerfilProfessorScreenState extends State<PerfilProfessorScreen> {
  bool _bioExpandida = false;
  int _diaSelecionado = 0;
  String? _horarioSelecionado;

  final List _dias = [
    {'dia': 'SEG', 'num': '13', 'dataCompleta': 'SEG, 13 de Maio'},
    {'dia': 'TER', 'num': '14', 'dataCompleta': 'TER, 14 de Maio'},
    {'dia': 'QUA', 'num': '15', 'dataCompleta': 'QUA, 15 de Maio'},
    {'dia': 'QUI', 'num': '16', 'dataCompleta': 'QUI, 16 de Maio'},
    {'dia': 'SEX', 'num': '17', 'dataCompleta': 'SEX, 17 de Maio'},
  ];

  @override
  void initState() {
    super.initState();
    if (widget.professor.horariosDisponiveis.isNotEmpty) {
      _horarioSelecionado = widget.professor.horariosDisponiveis.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    final prof = widget.professor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil do Professor'),
        backgroundColor: AppTheme.surface,
        foregroundColor: AppTheme.onSurface,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card Superior do Professor
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 44,
                        backgroundColor: AppTheme.surfaceContainerLow,
                        child: const Icon(
                          Icons.person_rounded,
                          size: 50,
                          color: AppTheme.primary,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star,
                              size: 14,
                              color: AppTheme.onSecondaryContainer,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              prof.nota.toStringAsFixed(1),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                                color: AppTheme.onSecondaryContainer,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    prof.nome,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.verified,
                        size: 16,
                        color: AppTheme.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        prof.titulo,
                        style: const TextStyle(
                          color: AppTheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      Chip(
                        label: const Text('FLUENTE EM LIBRAS'),
                        backgroundColor:
                            AppTheme.success.withValues(alpha: 0.14),
                        labelStyle: const TextStyle(
                          color: AppTheme.success,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Chip(
                        label: Text('${prof.anosExperiencia}+ ANOS DE EXP'),
                        backgroundColor: AppTheme.surfaceContainerLow,
                        labelStyle: const TextStyle(
                          color: AppTheme.primary,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Sobre a Experiência (Stateful: expandir/recolher)
            Text(
              'Sobre a Experiência',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    prof.bio,
                    maxLines: _bioExpandida ? null : 3,
                    overflow: _bioExpandida
                        ? TextOverflow.visible
                        : TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () =>
                        setState(() => _bioExpandida = !_bioExpandida),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _bioExpandida ? 'Ver menos' : 'Ver mais',
                          style: const TextStyle(
                            color: AppTheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(
                          _bioExpandida
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: AppTheme.primary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Investimento
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'INVESTIMENTO',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        'R\$ ${prof.precoAula.toStringAsFixed(2).replaceAll('.', ',')}',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(color: AppTheme.primary),
                      ),
                      const Text(' / por aula'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Disponibilidade Semanal
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Disponibilidade Semanal',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Text(
                  'Maio 2024',
                  style: TextStyle(
                    color: AppTheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(_dias.length, (index) {
                final selecionado = _diaSelecionado == index;
                return GestureDetector(
                  onTap: () => setState(() => _diaSelecionado = index),
                  child: Container(
                    width: 58,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: selecionado
                          ? AppTheme.primary
                          : AppTheme.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _dias[index]['dia']!,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: selecionado
                                ? Colors.white70
                                : AppTheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _dias[index]['num']!,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: selecionado
                                ? Colors.white
                                : AppTheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),

            // Grade de Horários (amarelo quando selecionado, conforme DESIGN.md)
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: prof.horariosDisponiveis.map((hora) {
                final selecionado = _horarioSelecionado == hora;
                return GestureDetector(
                  onTap: () => setState(() => _horarioSelecionado = hora),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: selecionado
                          ? AppTheme.secondaryContainer
                          : AppTheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      hora,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: selecionado
                            ? AppTheme.onSecondaryContainer
                            : AppTheme.onSurface,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 28),

            // Botões Chat e Agendar Agora
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Chat aberto com ${prof.nome}'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.chat_bubble_outline),
                    label: const Text('Chat'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: _horarioSelecionado == null
                        ? null
                        : () {
                            Navigator.pushNamed(
                              context,
                              '/agendamento',
                              arguments: {
                                'professor': prof,
                                'data': _dias[_diaSelecionado]['dataCompleta']!,
                                'horario': _horarioSelecionado!,
                              },
                            );
                          },
                    icon: const Icon(Icons.calendar_month),
                    label: const Text('Agendar Agora'),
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
          ],
        ),
      ),
    );
  }
}