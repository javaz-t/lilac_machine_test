import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lilac_machine_test/const.dart';
import 'package:lilac_machine_test/model/movie.dart';
import 'package:lilac_machine_test/model/movie_details.dart';

class OmdbService {
  Future<List<Movie>> fetchMovies({
    String search = 'avengers',
    int page = 1,
  }) async {
    final url = Uri.parse(
      "${AppConst.baseUrl}/?apikey=${AppConst.apiKey}&s=$search&page=$page",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);

      if (jsonData['Response'] == 'True' && jsonData['Search'] != null) {
        final List movies = jsonData['Search'];
        return movies.map((e) => Movie.fromJson(e)).toList();
      } else {
        throw Exception('No results found');
      }
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }

  Future<MovieDetail> fetchMovieDetail(String imdbID) async {
    final url = Uri.parse(
      "${AppConst.baseUrl}/?apikey=${AppConst.apiKey}&i=$imdbID&plot=full",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);

      if (jsonData['Response'] == 'True') {
        return MovieDetail.fromJson(jsonData);
      } else {
        throw Exception('Movie not found');
      }
    } else {
      throw Exception('Failed to load movie details: ${response.statusCode}');
    }
  }
}
