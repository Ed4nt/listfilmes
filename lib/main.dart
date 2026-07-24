import 'package:flutter/material.dart';
import 'package:listfilmes/listfilmes_views/my_home_page_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Filmes Favoritos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent
        )
      ),
      home: MyHomePage(),
    );
  }
}

