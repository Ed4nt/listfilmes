class ListaFilmesModel {
  String? imagem;
  String? titulo;

  ListaFilmesModel({
    this.imagem,
    this.titulo
  });

  factory ListaFilmesModel.fromjson(Map json) {
    return ListaFilmesModel(
      imagem: json['imagem'] ?? '',
      titulo: json['titulo'] ?? '',
    );
  }
}