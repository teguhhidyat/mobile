import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:star_wars_app/models/character.dart';

class CharacterService {
  static const String _baseUrl = "https://swapi.dev/api/people";

  // Get list characters dengan pagination
  Future<List<Character>> getCharacters({int page = 1}) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/?page=$page'));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final List results = jsonData['results'];

        List<Character> characters = results
            .map((characterData) => Character.fromJson(characterData))
            .toList();

        return characters;
      } else {
        throw Exception("Gagal mengambil data karakter");
      }
    } catch (e) {
      throw Exception("Gagal mengambil data karakter: $e");
    }
  }

  // Get character by ID
  Future<Character> getCharacterById(int id) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/$id/'));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return Character.fromJson(jsonData);
      } else {
        throw Exception("Gagal mengambil detail karakter");
      }
    } catch (e) {
      throw Exception("Gagal mengambil detail karakter: $e");
    }
  }

  // Search characters by name
  Future<List<Character>> searchCharacters(String name) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/?search=$name'));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final List results = jsonData['results'];

        List<Character> characters = results
            .map((characterData) => Character.fromJson(characterData))
            .toList();

        return characters;
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  // Get all characters (fetch all pages)
  Future<List<Character>> getAllCharacters() async {
    try {
      List<Character> allCharacters = [];
      int currentPage = 1;
      bool hasNextPage = true;

      while (hasNextPage) {
        final response = await http.get(Uri.parse('$_baseUrl/?page=$currentPage'));

        if (response.statusCode == 200) {
          final jsonData = json.decode(response.body);
          final List results = jsonData['results'];

          List<Character> characters = results
              .map((characterData) => Character.fromJson(characterData))
              .toList();

          allCharacters.addAll(characters);

          // Check if there's a next page
          hasNextPage = jsonData['next'] != null;
          currentPage++;
        } else {
          hasNextPage = false;
        }
      }

      return allCharacters;
    } catch (e) {
      throw Exception("Gagal mengambil semua karakter: $e");
    }
  }
}