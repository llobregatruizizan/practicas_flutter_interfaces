
import 'package:command_runner/command_runner.dart';
import 'package:logging/logging.dart';
import 'package:wikipedia/wikipedia.dart';

class GetArticleCommand extends Command {
  final Logger logger;

  GetArticleCommand({required this.logger});

  @override
  String get name => 'article';

  @override
  String get description => 'Read a Wikipedia article.';

  @override
  String get help => 'Retrieve an article using its title.';

  @override
  String get defaultValue => 'cat';

  @override
  String get valueHelp => 'STRING';

  @override
  Future<String> run(ArgResults args) async {
    final title = args.commandArg ?? defaultValue;

    logger.info('Retrieving article: $title');

    try {
      final articles = await getArticleByTitle(title);

      if (articles.isEmpty) {
        logger.warning('Article not found: $title');
        return 'Article not found.'.errorText;
      }

      final article = articles.first;

      final buffer = StringBuffer();

      buffer.writeln(article.title.titleText);
      buffer.writeln();

      final content = article.extract
          .split(' ')
          .take(500)
          .join(' ');

      buffer.writeln(content);

      logger.info('Article retrieved successfully.');

      return buffer.toString();
    } on Exception catch (error) {
      logger.warning(error.toString());
      return error.toString().errorText;
    }
  }
}
