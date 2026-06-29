import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../theme/comic_theme.dart';
import '../widgets/opportunity_card.dart';
import 'opportunity_detail_screen.dart';

class RadarScreen extends StatelessWidget {
  const RadarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _PageShell(
      title: 'El Radar',
      subtitle: 'Oportunidades detectadas para coleccionistas.',
      child: GridView.builder(
        itemCount: demoOpportunities.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: MediaQuery.sizeOf(context).width > 1100 ? 3 : 1,
          crossAxisSpacing: 18,
          mainAxisSpacing: 18,
          childAspectRatio: MediaQuery.sizeOf(context).width > 1100 ? .95 : 1.25,
        ),
        itemBuilder: (context, index) {
          final opportunity = demoOpportunities[index];
          return OpportunityCard(
            opportunity: opportunity,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => OpportunityDetailScreen(opportunity: opportunity),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _PageShell extends StatelessWidget {
  const _PageShell({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('COMIC RADAR', style: TextStyle(color: ComicColors.red, fontWeight: FontWeight.w900)),
            Text(title, style: Theme.of(context).textTheme.headlineLarge),
            Text(subtitle, style: const TextStyle(fontWeight: FontWeight.w800)),
            const SizedBox(height: 18),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}
