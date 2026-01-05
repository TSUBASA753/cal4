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
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'โปรแกรมคำนวณ',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w100),
            ),
            const SizedBox(height: 20),
            const Icon(Icons.percent_sharp,
              size: 50,
            ),
            const SizedBox(height: 25), // เพิ่มระยะห่าง
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/c'),
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFFE0AFA0),
                foregroundColor: const Color(0xFF8A817C),
                padding: const EdgeInsets.symmetric(
                    horizontal: 30, vertical: 15),
              ),
              child: const Text('Start', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 20)
          ],
        ),
      ),
    );
  }
}