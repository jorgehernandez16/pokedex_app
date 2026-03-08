import 'package:flutter/material.dart';
import '../models/pokemon.dart';
import '../services/pokemon_service.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Pokemon> allPokemon = [];
  List<Pokemon> filteredPokemon = [];

  late Future<List<Pokemon>> futurePokemon;
  final PokemonService service = PokemonService();

  @override
void initState() {
  super.initState();

  futurePokemon = service.fetchPokemonList().then((data) {

    allPokemon = data;
    filteredPokemon = data;

    return data;
  });
}

void searchPokemon(String query) {

  if (query.isEmpty) {
    setState(() {
      filteredPokemon = allPokemon;
    });
    return;
  }

  final results = allPokemon.where((pokemon) {
    return pokemon.name.toLowerCase().contains(query.toLowerCase());
  }).toList();

  setState(() {
    filteredPokemon = results;
  });
}

  String getPokemonImage(String url) {
    final id = url.split('/')[6];
    return "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pokedex"),
      ),
body: FutureBuilder<List<Pokemon>>(
  future: futurePokemon,
  builder: (context, snapshot) {

    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (snapshot.hasError) {
      return const Center(
        child: Text("Error cargando Pokémon"),
      );
    }

    final pokemonList = filteredPokemon;

    return Column(
      children: [

        Padding(
          padding: const EdgeInsets.all(10),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Buscar Pokémon",
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onChanged: searchPokemon,
          ),
        ),

        Expanded(
         child:  RefreshIndicator(
  onRefresh: () async {

    final data = await service.fetchPokemonList();

    setState(() {
      allPokemon = data;
      filteredPokemon = data;
    });
  },
          child: ListView.builder(
            itemCount: pokemonList.length,
            itemBuilder: (context, index) {

              final pokemon = pokemonList[index];
              final imageUrl = getPokemonImage(pokemon.url);

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: Card(
                  margin: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                  ),
                  child: ListTile(
                  leading: Image.network(imageUrl),
                  title: Text(
                    pokemon.name.toUpperCase(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    context.push('/detail/${pokemon.name}');
                  },
                ),
              ));
            },
          ),
        )
        ),
      ],
    );
  },
),
    );
  }
}