import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "App SP",
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        scaffoldBackgroundColor: Colors.blue.shade50,
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),
      home: Tampilan1(),
    );
  }
}

class Tampilan1 extends StatelessWidget {
  const Tampilan1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("App SP")),
      body: Center(child: Text("Selamat Datang di App SP")),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        label: Row(
          children: [
            Text("Next"),
            SizedBox(width: 4),
            Icon(Icons.arrow_forward),
          ],
        ),
      ),
    );
  }
}

class Tampilan2 extends StatelessWidget {
  const Tampilan2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}

class Tampilan3 extends StatelessWidget {
  const Tampilan3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
