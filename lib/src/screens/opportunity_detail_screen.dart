import 'package:flutter/material.dart';

import '../models/opportunity.dart';
import '../theme/comic_theme.dart';
import '../widgets/comic_badge.dart';
import '../widgets/comic_button.dart';
import '../widgets/comic_panel.dart';

class OpportunityDetailScreen extends StatelessWidget {
  const OpportunityDetailScreen({
    super.key,
    required this.opportunity,
  });

  final Opportunity opportunity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ComicColors.cream,
      appBar: AppBar(
        backgroundColor: ComicColors.black,
        foregroundColor: Colors.white,
        title: const Text('Opportunity'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            ComicPanel(
              color: ComicColors.yellow,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(children: [
                    for (final badge in opportunity.badges)
                      ComicBadge(text: badge, color: ComicColors.paper),
                  ]),
                  const SizedBox(height: 12),
                  Text(opportunity.title, style: Theme.of(context).textTheme.headlineLarge),
                  Text(opportunity.subtitle, style: const TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 14),
                  Text(
                    'RADAR SCORE ${opportunity.radarScore}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 28,
                      color: ComicColors.red,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('${opportunity.currency} ${opportunity.price.toStringAsFixed(2)} · ${opportunity.stock} disponibles',
                      style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                  const SizedBox(height: 18),
                  Text('¿Por qué aparece?', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  for (final reason in opportunity.reasons)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text('✓ $reason', style: const TextStyle(fontWeight: FontWeight.w900)),
                    ),
                  const SizedBox(height: 18),
                  ComicButton(
                    label: 'Ir a la tienda',
                    onPressed: () {},
                    color: ComicColors.red,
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
