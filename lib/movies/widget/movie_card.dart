import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../core/constants.dart';
import '../screens/movie_details_screen.dart';
// fichier pour la conception et la forme des cardes
class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({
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
    return Container(
      height: 145,
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 7,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFF202630),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withOpacity(0.06),
        ),
      ),

      child: InkWell(
        borderRadius: BorderRadius.circular(14),

        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MovieDetailsScreen(
                movie: movie,
              ),
            ),
          );
        },

        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                bottomLeft: Radius.circular(14),
              ),

              child: movie.posterPath.isNotEmpty
                  ? Image.network(
                "${Constants.imageUrl}${movie.posterPath}",
                width: 95,
                height: 145,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 95,
                    height: 145,
                    color: const Color(0xFF303844),
                    child: const Icon(
                      Icons.movie,
                      color: Colors.white54,
                      size: 35,
                    ),
                  );
                },
              )
                  : Container(
                width: 95,
                height: 145,
                color: const Color(0xFF303844),
                child: const Icon(
                  Icons.movie,
                  color: Colors.white54,
                  size: 35,
                ),
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Text(
                      movie.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_month,
                          color: Color(0xFFE5B65C),
                          size: 15,
                        ),

                        const SizedBox(width: 5),

                        Expanded(
                          child: Text(
                            formatDate(movie.releaseDate),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 9),

                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: Color(0xFFE5B65C),
                          size: 16,
                        ),

                        const SizedBox(width: 5),

                        Text(
                          movie.rating != null && movie.rating! > 0
                              ? movie.rating!.toStringAsFixed(1)
                              : "Not rated yet",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "View details  →",
                      style: TextStyle(
                        color: Color(0xFFE5B65C),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}