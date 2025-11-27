// File: lib/movie_page.dart

import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'movie_model.dart';

class MoviePage extends StatefulWidget {
  const MoviePage({super.key});

  @override
  State<MoviePage> createState() => _MoviePageState();
}

class _MoviePageState extends State<MoviePage> {
  final String apiKey = "3876a7c17a4a3bfdc87adc8faea67c3a";   // GANTI DI SINI

  late Future<List<Movie>> _futureMovies;

  @override
  void initState() {
    super.initState();
    _futureMovies = fetchNowPlaying();
  }

  Future<List<Movie>> fetchNowPlaying() async {
    final url = Uri.parse(
        "https://api.themoviedb.org/3/movie/now_playing?api_key=$apiKey");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);

      // ambil list results
      List results = jsonData['results'];

      // mapping ke list movie
      return results.map((item) => Movie.fromJson(item)).toList();
    } else {
      throw Exception("Gagal memuat film. Code: ${response.statusCode}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Film Now Playing")),
      body: FutureBuilder<List<Movie>>(
        future: _futureMovies,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData) {
            return const Center(child: Text("Tidak ada data"));
          }

          final movies = snapshot.data!;

          return ListView.builder(
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: movie.posterPath.isNotEmpty
                      ? Image.network(movie.fullPosterPath, width: 80)
                      : const Icon(Icons.movie, size: 50),

                  title: Text(
                    movie.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  subtitle: Text(
                    movie.overview,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
