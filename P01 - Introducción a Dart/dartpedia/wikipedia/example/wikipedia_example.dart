
import 'package:wikipedia/wikipedia.dart';

Future<void> main() async {
  try {
    print('Searching Wikipedia...');

    final summary = await getArticleSummaryByTitle(
      'Dart_(programming_language)',
    );

    print(summary.titles.normalized);
    print(summary.extract);
    print(summary.url);

    print('\nSearch results:');

    final results = await search('Flutter');

    print(results);
  } on Exception catch (error) {
    print('Error: $error');
  }
}
