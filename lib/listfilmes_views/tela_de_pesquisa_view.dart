import 'package:flutter/material.dart';
import 'package:listfilmes/listfilmes_repositories/search_films_repository.dart';

class MyCustomForm extends StatefulWidget {
  const MyCustomForm({super.key});

  @override
  State<StatefulWidget> createState() => _MyCustomFormState();

}

class _MyCustomFormState extends State<MyCustomForm> {

  final TextEditingController buscarFilmeController = TextEditingController();
  
  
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
                String query = buscarFilmeController.text;
                searchFilmes(query);
              },
              child: Icon(Icons.search)
            )
          )
        ],
      ),
    );
  }
}

class GridDeBusca extends StatelessWidget {
  const GridDeBusca({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GridView.builder(
        itemCount: 30,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 0,
          mainAxisSpacing: 0,
        ),
        itemBuilder: (context, index) {
          return Container(
            color: Colors.blue,
            child: Center(
              child: Text(
                'Item $index',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          );
        },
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