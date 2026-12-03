
import 'dart:io';

const String ansiEscapeLiteral = '\x1B';

Future<void> write(String text, {int duration = 50}) async {
  for (final line in text.split('\n')) {
    await Future<void>.delayed(
      Duration(milliseconds: duration),
      () => stdout.writeln(line),
    );
  }
}

enum ConsoleColor {
  lightBlue(184, 234, 254),
  red(242, 93, 80),
  yellow(249, 248, 196),
  grey(240, 240, 240),
  white(255, 255, 255);

  const ConsoleColor(this.r, this.g, this.b);

  final int r;
  final int g;
  final int b;

  String get enableForeground =>
      '$ansiEscapeLiteral[38;2;$r;$g;${b}m';

  String get enableBackground =>
      '$ansiEscapeLiteral[48;2;$r;$g;${b}m';

  static String get reset => '$ansiEscapeLiteral[0m';

  String applyForeground(String text) {
    return '$enableForeground$text$reset';
  }

  String applyBackground(String text) {
    return '$enableBackground$text$reset';
  }
}


extension TextRenderUtils on String {
  String get errorText =>
      ConsoleColor.red.applyForeground(this);

  String get instructionText =>
      ConsoleColor.yellow.applyForeground(this);

  String get titleText =>
      ConsoleColor.lightBlue.applyForeground(this);

  List<String> splitLinesByLength(int length) {
    final words = split(' ');
    final lines = <String>[];
    var currentLine = '';

    for (final word in words) {
      if (currentLine.isEmpty) {
        currentLine = word;
      } else if (currentLine.length + word.length + 1 <= length) {
        currentLine += ' $word';
      } else {
        lines.add(currentLine);
        currentLine = word;
      }
    }

    if (currentLine.isNotEmpty) {
      lines.add(currentLine);
    }

    return lines;
  }
}
