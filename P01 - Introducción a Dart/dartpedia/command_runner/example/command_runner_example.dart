
import 'dart:async';
import 'package:command_runner/command_runner.dart';

class PrettyEcho extends Command {
  PrettyEcho() {
    addFlag(
      'blue-only',
      abbr: 'b',
      help: 'Print all words in blue.',
    );
  }

  @override
  String get name => 'echo';

  @override
  bool get requiresArgument => true;

  @override
  String get description => 'Print colorful text.';

  @override
  String? get help => 'Displays text using different colors.';

  @override
  String? get valueHelp => 'STRING';

  @override
  FutureOr<String> run(ArgResults arg) {
    if (arg.commandArg == null) {
      throw ArgumentException(
        'This command requires an argument.',
        name,
      );
    }

    final words = arg.commandArg!.split(' ');
    final prettyWords = <String>[];

    for (var i = 0; i < words.length; i++) {
      final word = words[i];

      switch (i % 3) {
        case 0:
          prettyWords.add(word.titleText);
        case 1:
          prettyWords.add(word.instructionText);
        case 2:
          prettyWords.add(word.errorText);
      }
    }

    return prettyWords.join(' ');
  }
}

Future<void> main(List<String> arguments) async {
  final runner = CommandRunner()
    ..addCommand(PrettyEcho());

  await runner.run(arguments);
}
