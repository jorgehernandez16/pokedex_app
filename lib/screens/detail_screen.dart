import 'package:flutter/material.dart';
import '../services/pokemon_service.dart';
import '../models/pokemon_detail.dart';

class DetailScreen extends StatefulWidget {

  final String name;

  const DetailScreen({super.key, required this.name});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {

  late Future<PokemonDetail> futureDetail;
  final PokemonService service = PokemonService();

  @override
  void initState() {
    super.initState();
    futureDetail = service.fetchPokemonDetail(widget.name);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name.toUpperCase()),
      ),
      body: FutureBuilder<PokemonDetail>(
        future: futureDetail,
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Error cargando detalle"));
          }

          final pokemon = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
            children: [

              const SizedBox(height: 20),

              Image.network(
                pokemon.image,
                height: 200,
              ),

              const SizedBox(height: 20),

              Text(
                pokemon.name.toUpperCase(),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text("Altura: ${pokemon.height}"),
                      Text("Peso: ${pokemon.weight}"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Wrap(
                spacing: 10,
                children: pokemon.types
                    .map((type) => Chip(label: Text(type)))
                    .toList(),
              ),
            ],
          )
          );
        },
      ),
    );
  }
}