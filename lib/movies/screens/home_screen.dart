import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../models/movie.dart';
import '../widget/movie_card.dart';
// fichier pour organiser la page d'accueil
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService apiService = ApiService();

  List<Movie> movies = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchMovies();
  }

  Future<void> fetchMovies() async {
    try {
      final data = await apiService.getUpcomingMovies();

      final today = DateTime.now();

      final upcomingMovies = data.where((movie) {
        if (movie.releaseDate.isEmpty) {
          return false;
        }

        final releaseDate = DateTime.tryParse(movie.releaseDate);

        if (releaseDate == null) {
          return false;
        }

        return !releaseDate.isBefore(
          DateTime(today.year, today.month, today.day),
        );
      }).toList();

      if (!mounted) return;

      setState(() {
        movies = upcomingMovies;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = "Unable to load movies. Please try again.";
        isLoading = false;
      });

      debugPrint("Erreur : $e");
    }
  }

  Widget buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 25, 20, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "WELCOME TO",
            style: TextStyle(
              color: Color(0xFFE5B65C),
              fontSize: 12,
              letterSpacing: 3,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "MovieSpot 🎬",
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "Discover the movies you've been waiting for.",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 28),

          const Text(
            "Upcoming Movies",
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            "Explore the latest upcoming releases",
            style: TextStyle(
              color: Colors.white54,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF11151C),

      appBar: AppBar(
        backgroundColor: const Color(0xFF11151C),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "MovieSpot",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(
          color: Color(0xFFE5B65C),
        ),
      )
          : errorMessage != null
          ? Center(
        child: Text(
          errorMessage!,
          style: const TextStyle(color: Colors.white),
        ),
      )
          : movies.isEmpty
          ? const Center(
        child: Text(
          "No upcoming movies found",
          style: TextStyle(color: Colors.white),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.only(bottom: 20),
        itemCount: movies.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return buildHeader();
          }

          return MovieCard(
            movie: movies[index - 1],
          );
        },
      ),
    );
  }
}