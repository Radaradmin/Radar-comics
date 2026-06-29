class ArtistProfile {
  const ArtistProfile({
    required this.name,
    required this.status,
    required this.description,
    required this.badges,
  });

  final String name;
  final String status;
  final String description;
  final List<String> badges;
}
