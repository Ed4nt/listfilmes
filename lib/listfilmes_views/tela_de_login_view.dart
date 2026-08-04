import 'package:flutter/material.dart';
import 'package:listfilmes/listfilmes_repositories/create_guest_session_repository.dart';
import 'package:listfilmes/listfilmes_views/my_home_page_view.dart';

class TelaDeLogin extends StatefulWidget {
  const TelaDeLogin({super.key});
  @override
  State<StatefulWidget> createState() => _TelaDeLogin();
}

class _TelaDeLogin extends State<TelaDeLogin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FloatingActionButton(
              // TODO: Ajustar herotag
              child: Icon(Icons.login),
              onPressed: () {
                // createGuestSession();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MyHomePage()
                  )
                );
              }
            )
          ]
        )
      )
    );
  }
}