import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';
import 'constants.dart';
//fichier Chargé de communiquer avec l’API, de récupérer la liste des films et de la convertir en une liste d’objets Movie.
class ApiService {
  Future<List<Movie>> getUpcomingMovies() async {
    final firstResponse = await http.get(
      Uri.parse(
        "${Constants.baseUrl}/movie/upcoming?api_key=${Constants.apiKey}&page=3",
      ),
    );

    if (firstResponse.statusCode != 200) {
      throw Exception("Erreur de chargement des films");
    }

    final firstData = json.decode(firstResponse.body);

    final int totalPages = firstData['total_pages'] ?? 1;

    List<dynamic> allMovies = [
      ...firstData['results'],
    ];

    // Récupérer les pages suivantes
    for (int page = 2; page <= totalPages && page <= 6; page++) {
      final response = await http.get(
        Uri.parse(
          "${Constants.baseUrl}/movie/upcoming?api_key=${Constants.apiKey}&page=$page",
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        allMovies.addAll(data['results']);
      }
    }

    return allMovies
        .map((json) => Movie.fromJson(json))
        .toList();
  }
}