import 'package:flutter/material.dart';
import 'package:listfilmes/listfilmes_views/tela_de_pesquisa_view.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<StatefulWidget> createState() => _MyHomePageState();
}

class GridDeFilmes extends StatelessWidget {
  const GridDeFilmes({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GridView.count(
        crossAxisCount: 2,
        children: [
          Center(
            child: Text('Item 0'),
          ),
          Center(
            child: Text('Item 1'),
          ),
          Center(
            child: Text('Item 2'),
          ),
          Center(
            child: Text('Item 3'),
          )
        ],
      ),
    );
  }
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Filmes Favoritos'),
      ),
      body: GridDeFilmes(),
      floatingActionButton: FloatingActionButton(
        // onPressed precisa de implementação
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TelaDePesquisa()
            )
          );
        },
        child: Icon(Icons.search),
      ),
    );
  }
}