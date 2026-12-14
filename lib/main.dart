import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Row and Column',
      home: Scaffold(
        appBar: AppBar(title: Text('Row and Column')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KotakFavorite(Colors.blue.shade100, 'Kotak 1'),
                  SizedBox(width: 20),
                  KotakFavorite(Colors.blue.shade300, 'Kotak 2'),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KotakFavorite(Colors.cyan.shade200, 'Kotak 3'),
                  SizedBox(width: 20),
                  KotakFavorite(Colors.indigo.shade200, 'Kotak 4'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KotakFavorite extends StatelessWidget {
  final Color warna;
  final String teks;

  KotakFavorite(this.warna, this.teks);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: warna,
        border: Border.all(color: Colors.black, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.favorite, color: Colors.red, size: 40),
          Text(teks),
        ],
      ),
    );
  }
}
