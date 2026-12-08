import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../core/constants.dart';

class MovieDetailsScreen extends StatelessWidget {
  final Movie movie;

  const MovieDetailsScreen({
    super.key,
    required this.movie,
  });

  String formatDate(String date) {
    if (date.isEmpty) {
      return "Release date unavailable";
    }

    final parts = date.split('-');

    if (parts.length != 3) {
      return date;
    }

    return "${parts[2]}/${parts[1]}/${parts[0]}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF11151C),

      appBar: AppBar(
        backgroundColor: const Color(0xFF11151C),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text("Movie Details"),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),

                child: movie.posterPath.isNotEmpty
                    ? Image.network(
                  "${Constants.imageUrl}${movie.posterPath}",
                  width: 190,
                  height: 285,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 190,
                      height: 285,
                      color: const Color(0xFF303844),
                      child: const Icon(
                        Icons.movie,
                        color: Colors.white54,
                        size: 60,
                      ),
                    );
                  },
                )
                    : Container(
                  width: 190,
                  height: 285,
                  color: const Color(0xFF303844),
                  child: const Icon(
                    Icons.movie,
                    color: Colors.white54,
                    size: 60,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_month,
                        color: Color(0xFFE5B65C),
                        size: 18,
                      ),

                      const SizedBox(width: 7),

                      Text(
                        formatDate(movie.releaseDate),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Color(0xFFE5B65C),
                        size: 19,
                      ),

                      const SizedBox(width: 7),

                      Text(
                        movie.rating != null && movie.rating! > 0
                            ? "${movie.rating!.toStringAsFixed(1)} / 10"
                            : "Not rated yet",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  const Text(
                    "Synopsis",
                    style: TextStyle(
                      color: Color(0xFFE5B65C),
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    movie.overview.isNotEmpty
                        ? movie.overview
                        : "The story of this movie is not available yet.",
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.7,
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}