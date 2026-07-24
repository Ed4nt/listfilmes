import 'package:flutter/material.dart';

class GridDeBusca extends StatelessWidget {
  const GridDeBusca({super.key});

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
      )
    );
  }
}

class TelaDePesquisa extends StatefulWidget {
  const TelaDePesquisa({super.key});

  @override
  State<StatefulWidget> createState() => _TelaDePesquisa();
}

class _TelaDePesquisa extends State<TelaDePesquisa> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Buscar'),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new)
        ),
      ),
      body: GridDeBusca(),
    );
  }
}