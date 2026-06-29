import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../theme/comic_theme.dart';
import '../widgets/comic_badge.dart';
import '../widgets/comic_panel.dart';

class ArtistsScreen extends StatelessWidget {
  const ArtistsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: ListView(
          children: [
            Text('Artists', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 16),
            for (final artist in demoArtists)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: ComicPanel(
                  color: ComicColors.blue,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(artist.name, style: Theme.of(context).textTheme.headlineMedium),
                      Text(artist.status, style: const TextStyle(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 8),
                      Text(artist.description),
                      const SizedBox(height: 10),
                      Wrap(children: [
                        for (final badge in artist.badges)
                          ComicBadge(text: badge, color: ComicColors.yellow),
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
