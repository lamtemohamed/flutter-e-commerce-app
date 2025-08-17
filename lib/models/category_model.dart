class CategoryModel {
  final int id;
  final String nomCategorie;

  CategoryModel({required this.id, required this.nomCategorie});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(id: json['id'], nomCategorie: json['nom_categorie']);
  }
}
