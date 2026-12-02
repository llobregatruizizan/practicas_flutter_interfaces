
import 'dart:io';
import 'package:http/http.dart' as http;

const version = '0.0.1';

Future<void> main(List<String> arguments) async {
  if (arguments.isEmpty || arguments.first == 'help') {
    printUsage();
  } else if (arguments.first == 'version') {
    print('Dartpedia CLI version $version');
  } else if (arguments.first == 'wikipedia') {
    final inputArgs = arguments.length > 1
        ? arguments.sublist(1)
        : null;

    await searchWikipedia(inputArgs);
  } else {
    printUsage();
  }
}

Future<void> searchWikipedia(List<String>? arguments) async {
  final String articleTitle;

  if (arguments == null || arguments.isEmpty) {
    print('Enter an article title:');

    final inputFromStdin = stdin.readLineSync();

    if (inputFromStdin == null || inputFromStdin.isEmpty) {
      print('No article title provided.');
      return;
    }

    articleTitle = inputFromStdin;
  } else {
    articleTitle = arguments.join(' ');
  }

  print('Searching for "$articleTitle"...');

  final articleContent = await getWikipediaArticle(articleTitle);

  print(articleContent);
}

void printUsage() {
  print('Available commands: help, version, wikipedia <ARTICLE-TITLE>');
}

Future<String> getWikipediaArticle(String articleTitle) async {
  final url = Uri.https(
    'en.wikipedia.org',
    '/api/rest_v1/page/summary/$articleTitle',
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    return response.body;
  }

  return 'Error al obtener el artículo. Código: ${response.statusCode}';
}
