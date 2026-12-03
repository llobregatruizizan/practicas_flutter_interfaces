
import 'package:command_runner/command_runner.dart';
import 'package:logging/logging.dart';
import 'package:wikipedia/wikipedia.dart';

class SearchCommand extends Command {
  final Logger logger;

  SearchCommand({required this.logger}) {
    addFlag(
      'im-feeling-lucky',
      help: 'Show the summary of the first result.',
    );
  }

  @override
  String get name => 'search';

  @override
  String get description => 'Search Wikipedia articles.';

  @override
  String get help => 'Search for articles using a keyword.';

  @override
  bool get requiresArgument => true;

  @override
  String get valueHelp => 'STRING';

  @override
  Future<String> run(ArgResults args) async {
    final term = args.commandArg;

    if (term == null || term.trim().isEmpty) {
      throw ArgumentException(
        'Please include a search term',
        name,
      );
    }

    logger.info('Searching Wikipedia: $term');

    try {
      final results = await search(term);

      if (results.results.isEmpty) {
        return 'No articles found.';
      }

      final buffer = StringBuffer();

      if (args.flag('im-feeling-lucky')) {
        final firstResult = results.results.first;

        final summary = await getArticleSummaryByTitle(
          firstResult.title,
        );

        buffer.writeln(summary.titles.normalized.titleText);
        buffer.writeln(summary.extract);
        buffer.writeln();
      }

      buffer.writeln('Search results:'.titleText);

      for (final result in results.results) {
        buffer.writeln(result.title);
        buffer.writeln(result.url);
        buffer.writeln();
      }

      logger.info('Search completed successfully.');

      return buffer.toString();
    } on Exception catch (error) {
      logger.warning(error.toString());
      return error.toString().errorText;
    }
  }
}
