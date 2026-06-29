import 'package:flutter/material.dart';

import '../models/opportunity.dart';
import '../theme/comic_theme.dart';
import 'comic_badge.dart';
import 'comic_button.dart';
import 'comic_panel.dart';

class OpportunityCard extends StatelessWidget {
  const OpportunityCard({
    super.key,
    required this.opportunity,
    required this.onTap,
  });

  final Opportunity opportunity;
  final VoidCallback onTap;

  Color get accent {
    switch (opportunity.type) {
      case OpportunityType.exclusive:
        return ComicColors.yellow;
      case OpportunityType.signed:
        return ComicColors.red;
      case OpportunityType.commission:
        return ComicColors.blue;
      case OpportunityType.originalArt:
        return ComicColors.green;
      case OpportunityType.restock:
        return ComicColors.purple;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ComicPanel(
      color: accent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            children: [
              for (final badge in opportunity.badges)
                ComicBadge(text: badge, color: ComicColors.paper),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            opportunity.title,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 4),
          Text(
            opportunity.subtitle,
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _Score(score: opportunity.radarScore),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  '${opportunity.currency} ${opportunity.price.toStringAsFixed(2)} · ${opportunity.stock} disponibles',
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ComicButton(
            label: 'Ver oportunidad',
            color: ComicColors.red,
            onPressed: onTap,
          ),
        ],
      ),
    );
  }
}

class _Score extends StatelessWidget {
  const _Score({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      height: 72,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: ComicColors.black,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: ComicColors.paper, width: 4),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$score',
            style: const TextStyle(
              color: ComicColors.yellow,
              fontWeight: FontWeight.w900,
              fontSize: 24,
              height: .9,
            ),
          ),
          const Text(
            'RADAR',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 9,
            ),
          )
        ],
      ),
    );
  }
}
