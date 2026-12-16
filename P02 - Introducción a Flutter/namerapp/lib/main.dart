import 'package:flutter/material.dart';
import 'package:namerapp/appState.dart';
import 'package:namerapp/tema.dart';

import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Appstate funcionContexto(BuildContext context) => Appstate();

  final Color colorbase = Colors.orange;

  @override
  Widget build(BuildContext context) {
    final Tema miTema = Tema(colorbase);

    return ChangeNotifierProvider<Appstate>(
      create: funcionContexto,
      child: MaterialApp(
        title: 'Namer App',
        theme: miTema.getTema(),
        home: Home(),
      ),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<Appstate>();

    return Scaffold(
      body: Column(
        children: [
          Text('A random AWESOME idea:'),
          Text(appState.current.asLowerCase),
          ElevatedButton(
            onPressed: () {
              appState.getNext();
            },
            child: Text('Next'),
          ),
        ],
      ),
    );
  }
}