import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AvatarUsuario extends StatelessWidget {
  final String? fotoUrl;
  final String nome;
  final double raio;

  const AvatarUsuario({
    super.key,
    required this.fotoUrl,
    required this.nome,
    this.raio = 28,
  });

  @override
  Widget build(BuildContext context) {
    final inicial = nome.trim().isNotEmpty ? nome.trim()[0].toUpperCase() : '?';

    if (fotoUrl != null && fotoUrl!.trim().isNotEmpty) {
      final url = fotoUrl!.trim();
      final ImageProvider provider = url.startsWith('assets/')
          ? AssetImage(url)
          : NetworkImage(url) as ImageProvider;

      return CircleAvatar(
        radius: raio,
        backgroundColor: AppTheme.surfaceContainerLow,
        backgroundImage: provider,
        onBackgroundImageError: (_, __) {},
      );
    }

    return CircleAvatar(
      radius: raio,
      backgroundColor: AppTheme.primary.withValues(alpha: 0.14),
      child: Text(
        inicial,
        style: TextStyle(
          fontSize: raio * 0.75,
          fontWeight: FontWeight.bold,
          color: AppTheme.primary,
        ),
      ),
    );
  }
}