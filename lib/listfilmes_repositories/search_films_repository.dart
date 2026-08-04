import 'package:dio/dio.dart';
import 'package:listfilmes/listfilmes_services/auth_service.dart';
import 'package:listfilmes/listfilmes_models/search_filmes_model.dart';


final _dio = Dio(options);
String language = 'pt-BR';
int page = 1;



Future<SearchFilmesModel> searchFilmes(String query) async {
  try {
    Response response = await _dio.get('/search/movie?query=$query&language=$language&page=$page');
    Map json = response.data;
    SearchFilmesModel searchFilmes = SearchFilmesModel.fromJson(json);
    return searchFilmes;
  } catch (e) {
    throw Exception('Ocorreu um erro ao realizar a busca: $e');
  }
}