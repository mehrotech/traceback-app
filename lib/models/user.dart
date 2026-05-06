class AppUser {
  final String id;
  final String name;
  final String phone;
  String city;
  final int gradIndex;
  final String initials;
  final int trustPoints;
  final int finds;
  final int returns;
  final double rating;
  final List<String> badges;
  final int rank;

  AppUser({
    required this.id,
    required this.name,
    required this.phone,
    required this.city,
    required this.gradIndex,
    required this.initials,
    required this.trustPoints,
    required this.finds,
    required this.returns,
    required this.rating,
    required this.badges,
    required this.rank,
  });
}
