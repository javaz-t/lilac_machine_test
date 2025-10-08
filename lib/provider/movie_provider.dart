import 'package:flutter/material.dart';
import '../model/movie.dart';
import '../model/movie_details.dart';
import '../service/move_service.dart';

class MovieProvider extends ChangeNotifier {
  final OmdbService _omdbService = OmdbService();

  List<Movie> _movies = [];
  MovieDetail? _movieDetail;
  bool _isLoading = true;
  String? _error;

  List<Movie> get movies => _movies;
  MovieDetail? get movieDetail => _movieDetail;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchMovies({String search = 'avengers'}) async {
    _isLoading = true;
    notifyListeners();

    try {
      _movies = await _omdbService.fetchMovies(search: search);
      _error = null;
    } catch (e) {
      print(e);
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchMovieDetail(String imdbID) async {
    _isLoading = true;
    notifyListeners();

    try {
      _movieDetail = await _omdbService.fetchMovieDetail(imdbID);
      _error = null;
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  void clearDetail() {
    _movieDetail = null;
    notifyListeners();
  }
}
