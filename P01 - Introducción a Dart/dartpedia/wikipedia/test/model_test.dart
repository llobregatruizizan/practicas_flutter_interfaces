
import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';
import 'package:wikipedia/wikipedia.dart';

void main() {
  group('Wikipedia JSON tests', () {
    test('Test Summary', () async {
      final text = await File(
        'test/test_data/dart_lang_summary.json',
      ).readAsString();

      final data = jsonDecode(text) as Map<String, Object?>;

      final summary = Summary.fromJson(data);

      expect(summary.titles.canonical, 'Dart_(programming_language)');
      expect(summary.lang, 'en');
    });

    test('Test Article', () async {
      final text = await File(
        'test/test_data/cat_extract.json',
      ).readAsString();

      final data = jsonDecode(text) as Map<String, Object?>;

      final articles = Article.listFromJson(data);

      expect(articles.length, 1);
      expect(articles.first.title, 'Cat');
    });

    test('Test SearchResults', () async {
      final text = await File(
        'test/test_data/open_search_response.json',
      ).readAsString();

      final data = jsonDecode(text) as List<Object?>;

      final search = SearchResults.fromJson(data);

      expect(search.results.length, greaterThan(1));
      expect(search.searchTerm, 'dart');
    });
  });
}
