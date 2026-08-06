class SearchFilmesModel {
  int? page;
  List<Map<String, dynamic>>? results;
  int? totalPages;
  int? totalResults;

  SearchFilmesModel({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory SearchFilmesModel.fromJson(Map json) {
    return SearchFilmesModel(
      page: json['page'] ?? 1,
      results: json['results'] ?? '',
      totalPages: json['total_pages'] ?? 1,
      totalResults: json['total_results'] ?? 0,
    );
  }
}