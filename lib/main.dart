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
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            textStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      home: Tampilan1(),
    );
  }
}

class Tampilan1 extends StatelessWidget {
  Tampilan1({super.key});

  final angka1 = TextEditingController();
  final angka2 = TextEditingController();
  final hasil = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("App SP")),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            // 1. Input angka 1
            TextFormField(
              controller: angka1,
              decoration: InputDecoration(labelText: "Masukkan angka ke-1"),
            ),
            SizedBox(height: 20),
            // 2. Input angka 2
            TextFormField(
              controller: angka2,
              decoration: InputDecoration(labelText: "Masukkan angka ke-2"),
            ),
            SizedBox(height: 20),
            // 3. Tombol "Hitung"
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  int a = int.parse(angka1.text);
                  int b = int.parse(angka2.text);
                  int c = a * b;
                  hasil.text = c.toString();
                },
                child: Text("Hitung"),
              ),
            ),
            SizedBox(height: 30),
            // 4. Output Hasil hitung
            TextFormField(
              controller: hasil,
              readOnly: true,
              decoration: InputDecoration(labelText: "Hasil hitung"),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Tampilan2()),
          );
        },
        label: Row(
          children: [
            Text("Latihan"),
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
    return Scaffold(
      appBar: AppBar(title: Text("Latihan SP")),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            // 1. Input angka 1
            TextFormField(
              decoration: InputDecoration(labelText: "Masukkan angka ke-1"),
            ),
            SizedBox(height: 20),
            // 2. Input angka 2
            TextFormField(
              decoration: InputDecoration(labelText: "Masukkan angka ke-2"),
            ),
            SizedBox(height: 20),
            // 3. Tombol "Hitung"
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () {}, child: Text("+")),
                ElevatedButton(onPressed: () {}, child: Text("-")),
                ElevatedButton(onPressed: () {}, child: Text("×")),
                ElevatedButton(onPressed: () {}, child: Text("÷")),
              ],
            ),
            SizedBox(height: 30),
            // 4. Output Hasil hitung
            TextFormField(
              readOnly: true,
              decoration: InputDecoration(labelText: "Hasil hitung"),
            ),
          ],
        ),
      ),
    );
  }
}
