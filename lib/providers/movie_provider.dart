import 'package:demomoviedtls/models/movie.dart';
import 'package:demomoviedtls/services/api_service.dart';
import 'package:flutter/material.dart';

class MovieProvider with ChangeNotifier {
  final ApiService _api = ApiService();

  List<Movie> _movies = [];
  List<Movie> _favorites = [];
  bool _loading = false;
  String _error = '';
  int _currentPage = 1;
  bool _hasMore = true;

  List<Movie> get movies => _movies;
  List<Movie> get favorites => _favorites;
  bool get loading => _loading;
  String get error => _error;
  bool get hasMore => _hasMore;

  Future<void> fetchMovies() async {
    _loading = true;
    _currentPage = 1;
    _hasMore = true;
    notifyListeners();

    try {
      _movies = await _api.fetchMovies(page: _currentPage);
      _error = '';
    } catch (e) {
      _error = e.toString();
    }

    _loading = false;
    notifyListeners();
  }

  Future<void> loadMore() async {
    if (_loading || !_hasMore) return;

    _loading = true;
    notifyListeners();

    try {
      final newMovies = await _api.fetchMovies(page: _currentPage + 1);
      if (newMovies.isEmpty) {
        _hasMore = false;
      } else {
        _movies.addAll(newMovies);
        _currentPage++;
      }
    } catch (e) {
      _error = e.toString();
    }

    _loading = false;
    notifyListeners();
  }

  List<Movie> search(String query) {
    return _movies
        .where((m) => m.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  Future<List<Movie>> searchMovies(String query) async {
    try {
      return await _api.searchMovies(query);
    } catch (e) {
      return [];
    }
  }

  void toggleFavorite(Movie movie) {
    if (_favorites.contains(movie)) {
      _favorites.remove(movie);
    } else {
      _favorites.add(movie);
    }
    notifyListeners();
  }
}
