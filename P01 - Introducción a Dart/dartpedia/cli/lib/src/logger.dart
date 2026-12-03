
import 'dart:io';
import 'package:logging/logging.dart';

Logger initFileLogger(String name) {
  hierarchicalLoggingEnabled = true;

  final logger = Logger(name);
  logger.level = Level.ALL;

  final now = DateTime.now();
  final projectDir = File(
    Platform.script.toFilePath(),
  ).parent.parent;

  final directory = Directory('${projectDir.path}/logs');

  directory.createSync(recursive: true);

  final file = File(
    '${directory.path}/${now.year}_${now.month}_${now.day}_$name.txt',
  );

  logger.onRecord.listen((record) {
    final message =
        '[${record.time}] ${record.level.name}: ${record.message}';

    file.writeAsStringSync(
      '$message\n',
      mode: FileMode.append,
    );
  });

  return logger;
}
