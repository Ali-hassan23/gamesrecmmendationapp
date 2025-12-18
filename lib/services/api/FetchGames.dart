// ignore_for_file: prefer_const_declarations
import 'package:http/http.dart' as http;
import 'dart:convert';

final String apiUrl =
    "https://api.rawg.io/api/games?key=dfcae4c779ef4682aca8fb38850c79d1";

Future<List<dynamic>> fetchAllGames() async {
  var result = await http.get(Uri.parse(apiUrl));
  if (result.statusCode == 200) {
    print("Calling api");
    return json.decode(result.body)['results'];
  } else {
    throw Exception("Failed to load games");
  }
}

Future<List<dynamic>> fetchSerachedGames(String query) async {
  var result = await http.get(Uri.parse(
      "https://api.rawg.io/api/games?key=dfcae4c779ef4682aca8fb38850c79d1&search=${query}"));
  if (result.statusCode == 200) {
    print("Calling api");
    return json.decode(result.body)['results'];
  } else {
    throw Exception("Failed to load games");
  }
}

Future<bool> fetchGameExists(String query) async {
  var result = await http.get(Uri.parse(
      "https://api.rawg.io/api/games/${query}?key=dfcae4c779ef4682aca8fb38850c79d1"));
  if (result.statusCode == 200) {
    final responseData = json.decode(result.body);
    // Check if the results array is not empty
    return responseData['results'] != null &&
        responseData['results'].isNotEmpty;
  } else {
    throw Exception("Failed to check game existence");
  }
}
