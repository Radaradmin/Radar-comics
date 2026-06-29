import 'package:flutter/material.dart';

import '../theme/comic_theme.dart';
import '../widgets/comic_panel.dart';

class FollowingScreen extends StatelessWidget {
  const FollowingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final alerts = [
      'Nueva exclusiva de una tienda que sigues',
      'Commission abierta de artista seguido',
      'Stock bajo en oportunidad guardada',
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: ListView(
          children: [
            Text('Following', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 12),
            const Text(
              'Tu radar personal: artistas, tiendas y oportunidades que sigues.',
              style: TextStyle(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 16),
            for (final alert in alerts)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: ComicPanel(
                  color: ComicColors.paper,
                  child: Row(
                    children: [
                      const Text('💥', style: TextStyle(fontSize: 34)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          alert,
                          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
