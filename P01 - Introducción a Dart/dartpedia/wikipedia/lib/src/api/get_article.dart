
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../model/article.dart';

Future<List<Article>> getArticleByTitle(String title) async {
  final client = http.Client();

  try {
    final parameters = {
      'action': 'query',
      'format': 'json',
      'titles': title.trim(),
      'prop': 'extracts',
      'explaintext': '',
    };

    final url = Uri.https(
      'en.wikipedia.org',
      '/w/api.php',
      parameters,
    );

    final response = await client.get(url);

    if (response.statusCode != 200) {
      throw HttpException(
        'Could not retrieve article: ${response.statusCode}',
      );
    }

    final data = jsonDecode(
      utf8.decode(response.bodyBytes),
    ) as Map<String, Object?>;

    return Article.listFromJson(data);
  } finally {
    client.close();
  }
}
