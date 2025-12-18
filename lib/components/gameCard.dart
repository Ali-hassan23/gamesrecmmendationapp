// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:gamesapp/pages/game_page.dart';

class GameCard extends StatelessWidget {
  final dynamic game;

  const GameCard({required this.game});

  String _title(dynamic game) {
    return game['name'] ?? "No title available";
  }

  String _releaseDate(dynamic game) {
    return game['released'] ?? "No release date available";
  }

  String _ratings(dynamic game) {
    return "Ratings: " + game['rating'].toString();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => GamePage(game: game)));
      },
      child: Column(
        children: <Widget>[
          ListTile(
            leading: CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(
                game['background_image'] ?? '',
              ),
            ),
            title: Text(_title(game)),
            subtitle: Text(_releaseDate(game)),
            trailing: Text(_ratings(game)),
          ),
        ],
      ),
    );
  }
}
