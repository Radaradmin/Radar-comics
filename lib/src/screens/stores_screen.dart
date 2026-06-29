import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../theme/comic_theme.dart';
import '../widgets/comic_badge.dart';
import '../widgets/comic_panel.dart';

class StoresScreen extends StatelessWidget {
  const StoresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: ListView(
          children: [
            Text('Stores', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 16),
            for (final store in demoStores)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: ComicPanel(
                  color: ComicColors.yellow,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(store.name, style: Theme.of(context).textTheme.headlineMedium),
                      Text(store.country, style: const TextStyle(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 8),
                      Text(store.description),
                      const SizedBox(height: 10),
                      Wrap(children: [
                        for (final badge in store.badges)
                          ComicBadge(text: badge, color: ComicColors.paper),
                      ]),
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
