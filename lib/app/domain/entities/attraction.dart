class Attraction {
  final String name;
  final String image;
  final String? neighborhood;
  final String category;
  final double rating;

  Attraction({
    required this.name,
    required this.image,
    this.neighborhood,
    required this.category,
    required this.rating,
  });
}
