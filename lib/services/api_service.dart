import 'package:dio/dio.dart';
import '../models/movie.dart';

class ApiService {
  final Dio _dio = Dio();

  final String apiKey = "f0feb77f";

  Future<List<Movie>> searchMovies(String query, {int page = 1}) async {
    final response = await _dio.get(
      "http://www.omdbapi.com/",
      queryParameters: {"apikey": apiKey, "s": query, "page": page},
      options: Options(receiveTimeout: Duration(seconds: 10)),
    );

    final data = response.data;

    if (data['Response'] == "True") {
      return (data['Search'] as List).map((e) => Movie.fromJson(e)).toList();
    } else {
      return [];
    }
  }

  Future<List<Movie>> fetchMovies({int page = 1}) async {
    return await searchMovies('movie', page: page);
  }
}
