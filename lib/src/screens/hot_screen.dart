import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../theme/comic_theme.dart';
import '../widgets/comic_panel.dart';

class HotScreen extends StatelessWidget {
  const HotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hot = demoOpportunities.where((o) => o.radarScore >= 90).toList();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: ListView(
          children: [
            Text('HOT TODAY', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 16),
            for (final item in hot)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: ComicPanel(
                  color: ComicColors.red,
                  child: Row(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: ComicColors.yellow,
                          border: Border.all(color: ComicColors.black, width: 4),
                        ),
                        child: Text(
                          '${item.radarScore}',
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.title, style: Theme.of(context).textTheme.titleLarge),
                            Text('${item.store} · ${item.stock} disponibles',
                                style: const TextStyle(fontWeight: FontWeight.w900)),
                          ],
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
