import 'package:demomoviedtls/models/review.dart';
import 'package:flutter/material.dart';

class ReviewProvider with ChangeNotifier {
  final Map<String, List<Review>> _reviews = {};

  void addReview(String movieId, String comment, double rating) {
    _reviews.putIfAbsent(movieId, () => []);
    _reviews[movieId]!.add(
      Review(movieId: movieId, comment: comment, rating: rating),
    );
    notifyListeners();
  }

  List<Review> getReviews(String movieId) {
    return _reviews[movieId] ?? [];
  }
}
