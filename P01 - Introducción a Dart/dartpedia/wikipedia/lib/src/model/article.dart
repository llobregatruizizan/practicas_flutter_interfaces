
class Article {
  final String title;
  final String extract;

  Article({
    required this.title,
    required this.extract,
  });

  static List<Article> listFromJson(Map<String, Object?> json) {
    final articles = <Article>[];

    if (json case {
      'query': {
        'pages': Map<String, Object?> pages,
      },
    }) {
      for (final page in pages.values) {
        if (page case {
          'title': String title,
          'extract': String extract,
        }) {
          articles.add(
            Article(title: title, extract: extract),
          );
        }
      }

      return articles;
    }

    throw FormatException('Invalid article data');
  }

  Map<String, Object?> toJson() {
    return {
      'title': title,
      'extract': extract,
    };
  }

  @override
  String toString() => '$title: $extract';
}
