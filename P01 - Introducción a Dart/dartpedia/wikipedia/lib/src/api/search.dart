
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../model/search_results.dart';

Future<SearchResults> search(String searchTerm) async {
  final client = http.Client();

  try {
    final parameters = {
      'action': 'opensearch',
      'format': 'json',
      'search': searchTerm,
    };

    final url = Uri.https(
      'en.wikipedia.org',
      '/w/api.php',
      parameters,
    );

    final response = await client.get(url);

    if (response.statusCode != 200) {
      throw HttpException(
        'Search failed: ${response.statusCode}',
      );
    }

    final data = jsonDecode(
      utf8.decode(response.bodyBytes),
    ) as List<Object?>;

    return SearchResults.fromJson(data);
  } finally {
    client.close();
  }
}
