class PokemonDetail {
  final String name;
  final String image;
  final int height;
  final int weight;
  final List<String> types;

  PokemonDetail({
    required this.name,
    required this.image,
    required this.height,
    required this.weight,
    required this.types,
  });

  factory PokemonDetail.fromJson(Map<String, dynamic> json) {
    return PokemonDetail(
      name: json['name'],
      image: json['sprites']['front_default'],
      height: json['height'],
      weight: json['weight'],
      types: (json['types'] as List)
          .map((t) => t['type']['name'] as String)
          .toList(),
    );
  }
}