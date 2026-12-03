
class SearchResult {
  final String title;
  final String url;

  SearchResult({
    required this.title,
    required this.url,
  });
}

class SearchResults {
  final List<SearchResult> results;
  final String? searchTerm;

  SearchResults(this.results, {this.searchTerm});

  factory SearchResults.fromJson(List<Object?> json) {
    if (json case [
      String term,
      List titles,
      List _,
      List urls,
    ]) {
      if (titles.length != urls.length) {
        throw FormatException('Invalid number of results');
      }

      final results = <SearchResult>[];

      for (int i = 0; i < titles.length; i++) {
        results.add(
          SearchResult(
            title: titles[i] as String,
            url: urls[i] as String,
          ),
        );
      }

      return SearchResults(results, searchTerm: term);
    }

    throw FormatException('Invalid search data');
  }

  @override
  String toString() {
    final buffer = StringBuffer();

    buffer.writeln('Search results for $searchTerm:');

    for (final result in results) {
      buffer.writeln('${result.title}: ${result.url}');
    }

    return buffer.toString();
  }
}
