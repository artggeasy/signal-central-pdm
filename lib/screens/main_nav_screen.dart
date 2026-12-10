import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';
import '../theme/app_theme.dart';
import 'inicio_screen.dart';

class MainNavScreen extends ConsumerStatefulWidget {
  const MainNavScreen({super.key});

  @override
  ConsumerState<MainNavScreen> createState() => _MainNavScreenState();
}

class _MainNavScreenState extends ConsumerState<MainNavScreen> {
  int _abaAtual = 0;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authStateProvider).value;
    final agendamentosAsync = ref.watch(agendamentosUsuarioProvider);

    final telas = [
      InicioScreen(
        onSelecionarProfessor: (professor) {
          Navigator.pushNamed(
            context,
            '/perfil-professor',
            arguments: professor,
          );
        },
        onIrParaAulas: () => setState(() => _abaAtual = 1),
      ),
      // Aba Aulas (lista agendamentos do Firestore + botão para entrar na aula ao vivo)
      Scaffold(
        appBar: AppBar(
          title: const Text('Minhas Aulas'),
          backgroundColor: AppTheme.primary,
          foregroundColor: Colors.white,
        ),
        body: agendamentosAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Erro: $e')),
          data: (lista) {
            if (lista.isEmpty) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'Você ainda não possui aulas agendadas.\nEscolha um professor na aba Início!',
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: lista.length,
              itemBuilder: (context, index) {
                final ag = lista[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              ag.professorNome,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Chip(
                              label: Text(ag.status),
                              backgroundColor: ag.status == 'Concluído'
                                  ? Colors.green.shade100
                                  : AppTheme.secondaryContainer,
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text('${ag.data} • ${ag.horario}'),
                        Text(
                          '${ag.tipoAula} • R\$ ${ag.total.toStringAsFixed(2)} (${ag.metodoPagamento})',
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                '/aula-ao-vivo',
                                arguments: ag,
                              );
                            },
                            icon: const Icon(Icons.videocam_rounded),
                            label: const Text('Entrar na Aula ao Vivo'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primary,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
      // Aba Mensagens simples
      Scaffold(
        appBar: AppBar(
          title: const Text('Mensagens'),
          backgroundColor: AppTheme.primary,
          foregroundColor: Colors.white,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppTheme.primary,
                  child: Text('C', style: TextStyle(color: Colors.white)),
                ),
                title: Text('Professora Clesivane'),
                subtitle: Text('Olá! Tudo pronto para nossa aula de Libras?'),
                trailing: Text('09:15'),
              ),
            ),
          ],
        ),
      ),
      // Aba Perfil simples com Logout
      Scaffold(
        appBar: AppBar(
          title: const Text('Meu Perfil'),
          backgroundColor: AppTheme.primary,
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundColor: AppTheme.primary,
                child: Icon(Icons.person, size: 40, color: Colors.white),
              ),
              const SizedBox(height: 12),
              Text(
                user?.displayName ?? 'Estudante Signal Central',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(user?.email ?? ''),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () async {
                    await ref.read(authServiceProvider).sair();
                    if (!context.mounted) return;
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                  icon: const Icon(Icons.logout, color: Colors.red),
                  label: const Text(
                    'Sair da conta',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ];

    return Scaffold(
      body: telas[_abaAtual],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _abaAtual,
        onDestinationSelected: (index) => setState(() => _abaAtual = index),
        backgroundColor: AppTheme.surfaceContainerLowest,
        indicatorColor: AppTheme.primary.withValues(alpha: 0.12),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: AppTheme.primary),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.videocam_outlined),
            selectedIcon: Icon(Icons.videocam, color: AppTheme.primary),
            label: 'Aulas',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble, color: AppTheme.primary),
            label: 'Mensagens',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: AppTheme.primary),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}