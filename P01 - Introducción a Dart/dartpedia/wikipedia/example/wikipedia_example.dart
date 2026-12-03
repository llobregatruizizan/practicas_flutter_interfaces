
import 'dart:convert';
import 'package:wikipedia/wikipedia.dart';

void main() {
  const jsonText = '''
  {
    "title": "Dart",
    "extract": "Dart is a programming language."
  }
  ''';

  final data = jsonDecode(jsonText) as Map<String, Object?>;

  final article = Article(
    title: data['title'] as String,
    extract: data['extract'] as String,
  );

  print(article.title);
  print(article.extract);

  print(jsonEncode(article.toJson()));

  final search = SearchResults.fromJson([
    'Dart',
    ['Dart programming language'],
    [''],
    ['https://en.wikipedia.org/wiki/Dart_(programming_language)']
  ]);

  print(search);
}
