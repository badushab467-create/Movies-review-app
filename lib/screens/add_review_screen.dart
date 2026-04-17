import 'package:demomoviedtls/providers/review_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddReviewScreen extends StatefulWidget {
  final String movieId;

  AddReviewScreen(this.movieId);

  @override
  _AddReviewScreenState createState() => _AddReviewScreenState();
}

class _AddReviewScreenState extends State<AddReviewScreen> {
  final controller = TextEditingController();
  double rating = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Review")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Comment:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            TextField(
              controller: controller,
              maxLines: 5,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Write your review...',
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Rating: ${rating.toStringAsFixed(1)} ⭐',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Slider(
              value: rating,
              min: 1,
              max: 5,
              divisions: 4,
              label: rating.toStringAsFixed(1),
              onChanged: (v) => setState(() => rating = v),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              child: Text("Save Review"),
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  Provider.of<ReviewProvider>(
                    context,
                    listen: false,
                  ).addReview(widget.movieId, controller.text, rating);
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
