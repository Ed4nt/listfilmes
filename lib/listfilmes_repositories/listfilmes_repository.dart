import 'dart:convert';
import 'package:listfilmes/listfilmes_models/lista_filmes_model.dart';
import 'package:dio/dio.dart';

final dio = Dio();

Future<ListaFilmesModel> pegaFilmes(String filme) async {
  String uri = 'teste';
  Response response = await dio.get(uri);
  Map json = jsonDecode(response.data);
  ListaFilmesModel listaFilmes = ListaFilmesModel.fromjson(json);
  return listaFilmes;
}