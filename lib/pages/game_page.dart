// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:gamesapp/components/button.dart';

class GamePage extends StatefulWidget {
  final dynamic game;
  const GamePage({super.key, required this.game});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  bool showReviews = false; // To toggle the reviews dropdown

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    // Helper function to concatenate genre names
    String getGenres(dynamic genres) {
      if (genres == null || genres.isEmpty) return "Unknown";
      return genres.map((genre) => genre['name']).join(", ");
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.game['name'] ?? "No title available"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Game Background Image
            SizedBox(
              height: screenHeight * 0.5,
              width: double.infinity,
              child: Image.network(
                widget.game['background_image'] ?? "",
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Center(
                  child: Text("Image not available"),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),

                  // Game Title
                  Text(
                    widget.game['name'] ?? "Game Title",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 26,
                    ),
                  ),
                  SizedBox(height: 2),

                  // Release Date
                  Text(
                    "Released: ${widget.game['released'] ?? 'Unknown'}",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 16),

                  // Genres
                  Text(
                    "Genre: ${getGenres(widget.game['genres'])}",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 16),

                  // Rating Section
                  Row(
                    children: [
                      Text(
                        "Rating: ",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(Icons.star, color: Colors.yellow[700]),
                      Text(
                        widget.game['rating']?.toString() ?? "N/A",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        "(${widget.game['reviews_count'] ?? 0} reviews)",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),

                  // Metacritic Score
                  if (widget.game['metacritic'] != null)
                    Row(
                      children: [
                        Text(
                          "Metacritic: ",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green[600],
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            widget.game['metacritic'].toString(),
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  SizedBox(height: 16),

                  // Platforms Section
                  if (widget.game['platforms'] != null)
                    Wrap(
                      spacing: 10,
                      children: widget.game['platforms']
                          .map<Widget>((platform) => Chip(
                                label: Text(platform['platform']['name']),
                                backgroundColor: Colors.blue[100],
                              ))
                          .toList(),
                    ),
                  SizedBox(height: 20),

                  // Description Section
                  if (widget.game['description'] != null)
                    Text(
                      "About the Game:",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  if (widget.game['description'] != null)
                    Text(
                      widget.game['description'],
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Colors.grey[700],
                      ),
                    ),
                  SizedBox(height: 20),
                ],
              ),
            ),
            MyButton(buttonText: "Buy", onTap: () {}),
            SizedBox(
              height: 20,
            )
          ],
        ),
      ),
    );
  }
}
