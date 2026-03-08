import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/pokemon.dart';
import '../models/pokemon_detail.dart';

class PokemonService {

  Future<List<Pokemon>> fetchPokemonList() async {

    final response = await http.get(
      Uri.parse('https://pokeapi.co/api/v2/pokemon?limit=20'),
    );

    if (response.statusCode == 200) {

      final data = json.decode(response.body);

      List results = data['results'];

      return results.map((e) => Pokemon.fromJson(e)).toList();

    } else {
      throw Exception('Error loading pokemon');
    }
  }

  Future<PokemonDetail> fetchPokemonDetail(String name) async {

    final response = await http.get(
      Uri.parse('https://pokeapi.co/api/v2/pokemon/$name'),
    );

    if (response.statusCode == 200) {

      final data = json.decode(response.body);

      return PokemonDetail.fromJson(data);

    } else {
      throw Exception('Error loading pokemon detail');
    }
  }
}