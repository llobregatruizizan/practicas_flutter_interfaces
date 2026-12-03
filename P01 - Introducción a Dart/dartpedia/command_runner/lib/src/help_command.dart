
import 'dart:async';
import 'arguments.dart';
import 'console.dart';
import 'exceptions.dart';

class HelpCommand extends Command {
  HelpCommand() {
    addFlag(
      'verbose',
      abbr: 'v',
      help: 'Show detailed information.',
    );

    addOption(
      'command',
      abbr: 'c',
      help: 'Show information about a specific command.',
    );
  }

  @override
  String get name => 'help';

  @override
  String get description => 'Displays application help.';

  @override
  String? get help => 'Shows commands and available options.';

  @override
  FutureOr<String> run(ArgResults args) {
    final buffer = StringBuffer();

    buffer.writeln(runner.usage.titleText);

    if (args.flag('verbose')) {
      for (final command in runner.commands) {
        buffer.writeln(_renderCommandVerbose(command));
      }
    } else if (args.hasOption('command')) {
      final selected = args.getOption('command').input;

      final command = runner.commands.firstWhere(
        (cmd) => cmd.name == selected,
        orElse: () => throw ArgumentException(
          'Unknown command: $selected',
          name,
        ),
      );

      buffer.writeln(_renderCommandVerbose(command));
    } else {
      for (final command in runner.commands) {
        buffer.writeln(command.usage);
      }
    }

    return buffer.toString();
  }

  String _renderCommandVerbose(Command command) {
    final buffer = StringBuffer();

    buffer.writeln(command.usage.instructionText);
    buffer.writeln('    ${command.help ?? ""}');

    if (command.valueHelp != null) {
      buffer.writeln('    Argument: ${command.valueHelp}');
      buffer.writeln('    Required: ${command.requiresArgument}');
      buffer.writeln('    Default: ${command.defaultValue}');
    }

    buffer.writeln('    Available options:');

    for (final option in command.options) {
      buffer.writeln('      ${option.usage}');
    }

    return buffer.toString();
  }
}
