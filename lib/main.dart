import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gallery_app/models/pokemon.dart';
import 'package:gallery_app/services/service_pokemon.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const PokemonScreen(),
    );
  }
}

class PokemonScreen extends StatefulWidget {
  const PokemonScreen({super.key});

  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
  final TextEditingController _controller = TextEditingController();
  final ServicePokemon _servicePokemon = ServicePokemon();
  Future<Pokemon>? _futurePokemon;

  void _buscarPokemon() {
    setState(() {
      _futurePokemon = _servicePokemon.fetchPokemon(_controller.text);
      currentImageIndex = 0;
    });
  }

  int currentImageIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Galeria Pokemon")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Nombre de Pokemon ",
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _buscarPokemon,
                child: Text("Buscar el pokemon"),
              ),

              SizedBox(height: 20),
              Text("Datos de Pokemón"),
              SizedBox(height: 20),
              _futurePokemon == null
                  ? Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text("Ingresar un nombre"),
                    )
                  : Column(
                      children: [
                        FutureBuilder(
                          future: _futurePokemon,
                          builder: (context, datos) {
                            if (datos.connectionState ==
                                ConnectionState.waiting) {
                              return Center(child: CircularProgressIndicator());
                            }

                            if (datos.hasError) {
                              return Center(
                                child: Text(
                                  "Pokemon no existe o es un error en la api",
                                ),
                              );
                            }

                            final pokemon = datos.data!;

                            return SingleChildScrollView(
                              child: Column(
                                children: [
                                  Text(
                                    pokemon.name.toLowerCase(),
                                    style: TextStyle(
                                      fontSize: 25,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  SizedBox(height: 20),
                                  // Image.network(Pokemon.imageURL)
                                  SvgPicture.network(pokemon.imageURL),
                                  SizedBox(height: 20),
                                  Text(
                                    "Habilidades",
                                    style: TextStyle(
                                      fontSize: 25,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  Column(
                                    children: pokemon.abilities
                                        .map((ability) => Text(ability))
                                        .toList(),
                                  ),

                                  SizedBox(height: 20),

                                  Text(
                                    "Galeria",
                                    style: TextStyle(
                                      fontSize: 25,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),

                                  Column(
                                    children: [
                                      SizedBox(
                                        height: 300,
                                        child: Image.network(
                                          pokemon.images[currentImageIndex
                                              .clamp(
                                                0,
                                                pokemon.images.length - 1,
                                              )],
                                          fit: BoxFit.contain,
                                        ),
                                      ),

                                      SizedBox(height: 10),

                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          IconButton(
                                            icon: Icon(Icons.arrow_back_ios),
                                            onPressed: currentImageIndex > 0
                                                ? () {
                                                    setState(() {
                                                      currentImageIndex--;
                                                    });
                                                  }
                                                : null,
                                          ),

                                          IconButton(
                                            icon: Icon(Icons.arrow_forward_ios),
                                            onPressed:
                                                currentImageIndex <
                                                    pokemon.images.length - 1
                                                ? () {
                                                    setState(() {
                                                      currentImageIndex++;
                                                    });
                                                  }
                                                : null,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
