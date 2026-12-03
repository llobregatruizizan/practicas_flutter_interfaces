
import 'title_set.dart';

class Summary {
  final TitlesSet titles;
  final int pageid;
  final String extract;
  final String extractHtml;
  final String lang;
  final String dir;
  final String? url;
  final String? description;

  Summary({
    required this.titles,
    required this.pageid,
    required this.extract,
    required this.extractHtml,
    required this.lang,
    required this.dir,
    this.url,
    this.description,
  });

  factory Summary.fromJson(Map<String, Object?> json) {
    if (json case {
      'titles': Map<String, Object?> titles,
      'pageid': int pageid,
      'extract': String extract,
      'extract_html': String extractHtml,
      'lang': String lang,
      'dir': String dir,
      'content_urls': {
        'desktop': {'page': String url},
      },
    }) {
      return Summary(
        titles: TitlesSet.fromJson(titles),
        pageid: pageid,
        extract: extract,
        extractHtml: extractHtml,
        lang: lang,
        dir: dir,
        url: url,
        description: json['description'] as String?,
      );
    }

    throw FormatException('Invalid summary data');
  }

  @override
  String toString() {
    return '${titles.display}\n$extract\n$url';
  }
}
