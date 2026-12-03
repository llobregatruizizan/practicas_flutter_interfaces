
import 'package:command_runner/command_runner.dart';

const version = '0.0.1';

Future<void> main(List<String> arguments) async {
  final commandRunner = CommandRunner(
    onOutput: (String output) async {
      await write(output);
    },
    onError: (Object error) {
      print(error.toString().errorText);
    },
  )..addCommand(HelpCommand());

  await commandRunner.run(arguments);
}
