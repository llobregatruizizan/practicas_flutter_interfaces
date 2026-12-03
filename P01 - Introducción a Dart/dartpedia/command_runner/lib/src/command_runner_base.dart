
import 'dart:async';
import 'dart:collection';
import 'dart:io';

import 'arguments.dart';
import 'exceptions.dart';

class CommandRunner {
CommandRunner({this.onOutput, this.onError});
  final Map<String, Command> _commands = {};

  FutureOr<void> Function(String)? onOutput;
  FutureOr<void> Function(Object)? onError;

  UnmodifiableSetView<Command> get commands =>
      UnmodifiableSetView(_commands.values.toSet());

 
Future<void> run(List<String> input) async {
  try {
    final results = parse(input);

    if (results.command != null) {
      final output = await results.command!.run(results);
      final text = output.toString();

      if (onOutput == null) {
        print(text);
      } else {
        await onOutput!(text);
      }
    }
  } on Exception catch (exception) {
    if (onError != null) {
      await onError!(exception);
    } else {
      rethrow;
    }
  }
}


  void addCommand(Command command) {
    _commands[command.name] = command;
    command.runner = this;
  }

  ArgResults parse(List<String> input) {
    final results = ArgResults();

    if (input.isEmpty) {
      return results;
    }

    final command = _commands[input.first];

    if (command == null) {
      throw ArgumentException(
        'The first word of input must be a command.',
        null,
        input.first,
      );
    }

    results.command = command;
    input = input.sublist(1);

    if (input.isNotEmpty &&
        _commands.containsKey(input.first)) {
      throw ArgumentException(
        'Input can only contain one command.',
        command.name,
        input.first,
      );
    }

    int i = 0;

    while (i < input.length) {
      final current = input[i];

      if (current.startsWith('-')) {
        final name = _removeDash(current);

        final option = command.options.firstWhere(
          (option) =>
              option.name == name || option.abbr == name,
          orElse: () => throw ArgumentException(
            'Unknown option $current',
            command.name,
            current,
          ),
        );

        if (option.type == OptionType.flag) {
          results.options[option] = true;
        } else {
          if (i + 1 >= input.length ||
              input[i + 1].startsWith('-')) {
            throw ArgumentException(
              'Option ${option.name} requires an argument',
              command.name,
              option.name,
            );
          }

          i++;
          results.options[option] = input[i];
        }
      } else {
        if (results.commandArg != null) {
          throw ArgumentException(
            'Commands can only have up to one argument.',
            command.name,
            current,
          );
        }

        results.commandArg = current;
      }

      i++;
    }

    return results;
  }

  String _removeDash(String input) {
    if (input.startsWith('--')) {
      return input.substring(2);
    }

    if (input.startsWith('-')) {
      return input.substring(1);
    }

    return input;
  }

  String get usage {
    final exeFile = Platform.script.path.split('/').last;
    return 'Usage: dart bin/$exeFile <command> [commandArg?] [...options?]';
  }
}
