import 'package:flutter/material.dart';

class MyCustomForm extends StatefulWidget {
  const MyCustomForm({super.key});

  @override
  State<StatefulWidget> createState() => _MyCustomFormState();

}

class _MyCustomFormState extends State<MyCustomForm> {

  final buscarFilmeController = TextEditingController();

  @override
  void dispose() {
    buscarFilmeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(4),
                  child: TextFormField(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Buscar',
                    ),
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(4),
            child: FilledButton(
              style: FilledButton.styleFrom(
                minimumSize: const Size(60, 60)
              ), 
              onPressed: () {
                //TO-DO Implementar lógica do botão
              },
              child: Icon(Icons.search)
            )
          )
        ],
      ),
    );
  }


/*
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget> [
        Padding(
          padding: EdgeInsetsGeometry.all(8),
          child: TextFormField(
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Buscar',
            ),
            controller: buscarFilmeController,
          )
        ),
      ],
    );
  }
  */
}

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
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          MyCustomForm(),
          Expanded(
            child: GridDeBusca()
          ),
        ],
      )
    );
  }
}