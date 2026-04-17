import 'package:demomoviedtls/providers/movie_provider.dart';
import 'package:demomoviedtls/screens/detial_screen.dart';
import 'package:demomoviedtls/screens/favorites_screen.dart';
import 'package:demomoviedtls/screens/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<MovieProvider>(context, listen: false).fetchMovies(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MovieProvider>(context);

    final pages = [buildHome(provider), FavoritesScreen(), SearchScreen()];

    return Scaffold(
      appBar: AppBar(title: Text("Movies")),
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Fav"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
        ],
      ),
    );
  }

  Widget buildHome(MovieProvider provider) {
    if (provider.loading && provider.movies.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }

    if (provider.error.isNotEmpty && provider.movies.isEmpty) {
      return Center(child: Text(provider.error));
    }

    return GridView.builder(
      padding: EdgeInsets.all(8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: provider.movies.length + (provider.hasMore ? 1 : 0),
      itemBuilder: (_, i) {
        if (i == provider.movies.length) {
          // Load More button
          return Center(
            child: provider.loading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: provider.loadMore,
                    child: Text('Load More'),
                  ),
          );
        }

        final movie = provider.movies[i];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailScreen(movie)),
            );
          },
          child: Card(
            elevation: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: movie.poster != 'N/A'
                      ? Image.network(
                          movie.poster,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        )
                      : Container(
                          color: Colors.grey,
                          child: Icon(Icons.movie, size: 50),
                        ),
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(movie.year, style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
