
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../model/summary.dart';

Future<Summary> getRandomArticleSummary() {
  return _fetchSummary('/api/rest_v1/page/random/summary');
}

Future<Summary> getArticleSummaryByTitle(String articleTitle) {
  return _fetchSummary('/api/rest_v1/page/summary/$articleTitle');
}

Future<Summary> _fetchSummary(String path) async {
  final client = http.Client();

  try {
    final url = Uri.https('en.wikipedia.org', path);
    final response = await client.get(url);

    if (response.statusCode != 200) {
      throw HttpException(
        'Could not retrieve summary: ${response.statusCode}',
      );
    }

    final data = jsonDecode(
      utf8.decode(response.bodyBytes),
    ) as Map<String, Object?>;

    return Summary.fromJson(data);
  } finally {
    client.close();
  }
}
