import 'package:cal4/cal.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      title: 'EiEi',
      theme: ThemeData(


        appBarTheme: AppBarTheme(
            backgroundColor: Color(0xFFE0AFA0),
            foregroundColor: Color(0xFF8A817C)
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0x00000000)),
        scaffoldBackgroundColor: const Color(0xF0F3E6D9),
      ),
      routes: {
        '/' : (context) => MyHomePage(),
        '/c' : (context) => CalPage()
        },
    );
  }
}


class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return

      Scaffold(
      body: Center(
        child: TextButton(onPressed: () => Navigator.pushNamed(context, '/c' ),
          child: Text('Start'),
          style: TextButton.styleFrom(
            backgroundColor: Color(0xFFE0AFA0),
            foregroundColor: Color(0xFF8A817C),
          ),
        ),
      ),
    );
  }
}


