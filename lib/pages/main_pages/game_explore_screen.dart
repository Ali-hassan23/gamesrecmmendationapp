// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:gamesapp/components/gameCard.dart';
import 'package:gamesapp/services/api/FetchGames.dart';

class ExploreScreen extends StatefulWidget {
  @override
  _ExploreScreenState createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  Future<List<dynamic>>? _gamesFuture;
  final gameSearchController = TextEditingController();
  String _currentQuery = "";

  @override
  void initState() {
    super.initState();
    _gamesFuture = fetchAllGames();
  }

  // Fetch all games
  void _fetchAllGames() {
    setState(() {
      _gamesFuture = fetchAllGames();
      _currentQuery = ""; // Reset the query
    });
  }

  // Fetch searched games
  void _fetchSearchedGames(String query) {
    if (_currentQuery == query) return; // Avoid duplicate API calls for the same query
    setState(() {
      _gamesFuture = fetchSerachedGames(query);
      _currentQuery = query;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Explore"),
        automaticallyImplyLeading: false,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search Field
          TextField(
            controller: gameSearchController,
            decoration: InputDecoration(
              hintText: "Enter Game Name Here",
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (value) {
              if (value.isEmpty) {
                _fetchAllGames(); // Reset to all games if search field is cleared
              } else {
                _fetchSearchedGames(value); // Fetch based on query
              }
            },
          ),
          // Expanded Widget to wrap the FutureBuilder
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: _gamesFuture,
              builder: (BuildContext context,
                  AsyncSnapshot<List<dynamic>> snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                  return ListView.builder(
                    padding: EdgeInsets.all(8),
                    itemCount: snapshot.data!.length,
                    itemBuilder: (BuildContext context, int index) {
                      return GameCard(game: snapshot.data![index]);
                    },
                  );
                } else {
                  return Center(child: Text("No data available"));
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
