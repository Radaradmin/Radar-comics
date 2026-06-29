enum OpportunityType {
  exclusive,
  signed,
  commission,
  originalArt,
  restock,
}

class Opportunity {
  const Opportunity({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.store,
    required this.artist,
    required this.price,
    required this.currency,
    required this.stock,
    required this.radarScore,
    required this.badges,
    required this.reasons,
    required this.officialUrl,
  });

  final String id;
  final String title;
  final String subtitle;
  final OpportunityType type;
  final String store;
  final String artist;
  final double price;
  final String currency;
  final int stock;
  final int radarScore;
  final List<String> badges;
  final List<String> reasons;
  final String officialUrl;
}
