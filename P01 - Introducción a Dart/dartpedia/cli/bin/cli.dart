
import 'package:cli/cli.dart';
import 'package:command_runner/command_runner.dart';

Future<void> main(List<String> arguments) async {
  final logger = initFileLogger('errors');

  final app = CommandRunner(
    onOutput: (String output) async {
      await write(output);
    },
    onError: (Object error) {
      logger.warning(error.toString());
      print(error.toString().errorText);
    },
  )
    ..addCommand(HelpCommand())
    ..addCommand(SearchCommand(logger: logger))
    ..addCommand(GetArticleCommand(logger: logger));

  try {
    await app.run(arguments);
  } on Error catch (error, stackTrace) {
    logger.severe('Unexpected error', error, stackTrace);
    rethrow;
  }
}
