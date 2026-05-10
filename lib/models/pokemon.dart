class Pokemon {
  final String name;
  final List<String> abilities;
  final String imageURL;
  final List<String> images;

  Pokemon({
    required this.name,
    required this.abilities,
    required this.imageURL,
    required this.images,
  });

  factory Pokemon.fromJSON(Map<String, dynamic> json) {
    final abilitiesList = (json['abilities'] as List)
        .map((item) => item['ability']['name'] as String)
        .toList();

    final image = json['sprites']['other']['dream_world']['front_default'];

    final sprites = json['sprites'];

    List<String> images = [
      sprites['front_default'],
      sprites['back_default'],
      sprites['front_female'],
      sprites['back_female'],
      sprites['front_shiny'],
      sprites['back_shiny'],
      sprites['front_shiny_female'],
      sprites['back_shiny_female'],
    ].where((img) => img != null).cast<String>().toList();

    return Pokemon(
      name: json['name'],
      abilities: abilitiesList,
      imageURL: image,
      images: images,
    );
  }
}
