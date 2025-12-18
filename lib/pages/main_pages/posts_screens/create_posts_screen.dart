// ignore_for_file: prefer_const_constructors

import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class CreatePost extends StatefulWidget {
  const CreatePost({super.key});

  @override
  State<CreatePost> createState() => _CreatePostState();
}

class _CreatePostState extends State<CreatePost> {
  File? selectedImage; // To hold the selected image
  final TextEditingController postController =
      TextEditingController(); // For text input
  final TextEditingController gameNameController =
      TextEditingController(); // For game name input
  List<dynamic> searchResults = []; // For game search results
  String? selectedGame; // To store the selected game
  bool isSelling = false; // To track if the user checked "Are you selling?"
  bool isLoading = false; // To track loading state for game search

  Future<void> pickImage(ImageSource source) async {
    final image = await ImagePicker().pickImage(source: source);
    if (image == null) return;

    setState(() {
      selectedImage = File(image.path); // Convert XFile to File
    });
  }

  void showImageSourceActionSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text('Take Photo'),
              onTap: () {
                Navigator.pop(context);
                pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: Icon(Icons.photo_library),
              title: Text('Choose from Gallery'),
              onTap: () {
                Navigator.pop(context);
                pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> searchGames(String query) async {
    if (query.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Please enter a game name.')));
      return;
    }

    setState(() {
      isLoading = true;
      searchResults = [];
    });

    try {
      final response = await http.get(Uri.parse(
          "https://api.rawg.io/api/games?key=dfcae4c779ef4682aca8fb38850c79d1&search=$query"));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          searchResults = data['results'];
        });
      } else {
        throw Exception('Failed to fetch games');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: Unable to fetch games.')));
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void removeImage() {
    setState(() {
      selectedImage = null; // Clear the selected image
    });
  }

  void submitPost() {
    final postText = postController.text;

    if (postText.isEmpty && selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please add text or an image to create a post')),
      );
      return;
    }

    print('Post Submitted!');
    print('Text: $postText');
    print('Image: ${selectedImage?.path}');
    if (isSelling && selectedGame != null) {
      print('Selling Game: $selectedGame');
    }

    // Clear the form after submission
    postController.clear();
    gameNameController.clear();
    setState(() {
      selectedImage = null;
      isSelling = false;
      selectedGame = null;
      searchResults = [];
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Post created successfully!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Create Post'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // TextField for input
            TextField(
              controller: postController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'What\'s on your mind?',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),

            // Image Section
            if (selectedImage != null)
              Stack(
                alignment: Alignment.topRight,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Image.file(
                      selectedImage!,
                      width: 270,
                      height: 270,
                      fit: BoxFit.cover,
                    ),
                  ),
                  IconButton(
                    onPressed: removeImage,
                    icon: Icon(Icons.cancel, color: Colors.red),
                  ),
                ],
              )
            else
              ElevatedButton.icon(
                onPressed: showImageSourceActionSheet,
                icon: Icon(Icons.add_photo_alternate),
                label: Text('Add Image'),
              ),
            SizedBox(height: 16),

            // Selling Question with Checkbox
            Row(
              children: [
                Checkbox(
                  value: isSelling,
                  onChanged: (value) {
                    setState(() {
                      isSelling = value ?? false;
                    });
                  },
                ),
                Text(
                  "Are You Selling?",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            // Game Name Input and Search Button (if Selling)
            if (isSelling)
              Column(
                children: [
                  TextField(
                    controller: gameNameController,
                    decoration: InputDecoration(
                      hintText: 'Enter the name of the game',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      searchGames(gameNameController.text);
                    },
                    child: Text('Search Game'),
                  ),
                ],
              ),
            SizedBox(height: 16),

            // Search Results
            if (isLoading) CircularProgressIndicator(),
            if (!isLoading && searchResults.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: searchResults.length,
                  itemBuilder: (context, index) {
                    final game = searchResults[index];
                    return ListTile(
                      leading: game['background_image'] != null
                          ? Image.network(
                              game['background_image'],
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            )
                          : Icon(Icons.image_not_supported),
                      title: Text(game['name']),
                      subtitle: Text("Released: ${game['released'] ?? 'N/A'}"),
                      onTap: () {
                        setState(() {
                          selectedGame = game['name'];
                        });
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('Selected Game: ${game['name']}')));
                      },
                    );
                  },
                ),
              ),

            // Submit Button
            ElevatedButton(
              onPressed: submitPost,
              child: Text('Post'),
            ),
          ],
        ),
      ),
    );
  }
}
