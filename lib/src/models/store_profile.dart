class StoreProfile {
  const StoreProfile({
    required this.name,
    required this.country,
    required this.description,
    required this.badges,
  });

  final String name;
  final String country;
  final String description;
  final List<String> badges;
}
