import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../models/agendamento.dart';
import '../theme/app_theme.dart';

class AulaAoVivoScreen extends StatefulWidget {
  final Agendamento agendamento;

  const AulaAoVivoScreen({super.key, required this.agendamento});

  @override
  State<AulaAoVivoScreen> createState() => _AulaAoVivoScreenState();
}

class _AulaAoVivoScreenState extends State<AulaAoVivoScreen> {
  late VideoPlayerController _controller;
  bool _videoPronto = false;
  bool _maoLevantada = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/videos/aula_libras.mp4')
      ..initialize().then((_) {
        if (!mounted) return;
        setState(() => _videoPronto = true);
        _controller.setLooping(true);
        _controller.play();
      }).catchError((_) {
        // Fallback visual caso o mp4 ainda não esteja na pasta assets
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181C23),
      body: SafeArea(
        child: Stack(
          children: [
            // Fundo: Vídeo do Professor ou Simulação Visual
            Center(
              child: _videoPronto
                  ? AspectRatio(
                      aspectRatio: _controller.value.aspectRatio,
                      child: VideoPlayer(_controller),
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.sign_language_rounded,
                          size: 96,
                          color: Colors.white54,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Transmissão de ${widget.agendamento.professorNome}',
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
            ),

            // Barra Superior (AO VIVO + Título + Cronômetro)
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red.shade700,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.circle, size: 8, color: Colors.white),
                        SizedBox(width: 6),
                        Text(
                          'AO VIVO',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Aula de Libras: Expressões Faciais',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          widget.agendamento.professorNome,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.access_time, size: 14, color: Colors.white),
                        SizedBox(width: 4),
                        Text(
                          '42:15',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Miniatura "VOCÊ"
            Positioned(
              top: 84,
              right: 16,
              child: Container(
                width: 105,
                height: 145,
                decoration: BoxDecoration(
                  color: Colors.grey.shade800,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white24, width: 2),
                ),
                child: Stack(
                  children: [
                    const Center(
                      child: Icon(Icons.person, size: 42, color: Colors.white54),
                    ),
                    Positioned(
                      bottom: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'VOCÊ',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Legenda da Aula
            Positioned(
              bottom: 100,
              left: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(fontSize: 16, height: 1.4),
                    children: [
                      TextSpan(
                        text: 'Professor: ',
                        style: TextStyle(
                          color: AppTheme.secondaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(
                        text:
                            'O sinal de "Inclusão" é feito com as mãos espalmadas, realizando este movimento circular que abraça o espaço...',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Controles Inferiores (Levantar mão + Encerrar Aula)
            Positioned(
              bottom: 20,
              left: 24,
              right: 24,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FloatingActionButton(
                    heroTag: 'btn_mao',
                    backgroundColor: _maoLevantada
                        ? AppTheme.secondaryContainer
                        : Colors.white24,
                    onPressed: () {
                      setState(() => _maoLevantada = !_maoLevantada);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            _maoLevantada
                                ? 'Você levantou a mão!'
                                : 'Mão abaixada.',
                          ),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    child: Icon(
                      Icons.front_hand,
                      color: _maoLevantada
                          ? AppTheme.onSecondaryContainer
                          : Colors.white,
                    ),
                  ),
                  FloatingActionButton.extended(
                    heroTag: 'btn_encerrar',
                    backgroundColor: Colors.red.shade700,
                    foregroundColor: Colors.white,
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        '/avaliar-aula',
                        arguments: widget.agendamento,
                      );
                    },
                    icon: const Icon(Icons.call_end),
                    label: const Text('Encerrar Aula'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}