class PaysModel {
  final int id;
  final String nomPays;

  PaysModel({required this.id, required this.nomPays});

  // Méthode pour convertir les données JSON en instance de PaysModel
  factory PaysModel.fromJson(Map<String, dynamic> json) {
    return PaysModel(id: json['id'], nomPays: json['nom_pays']);
  }

  // Méthode pour convertir une instance de PaysModel en JSON
  Map<String, dynamic> toJson() {
    return {'id': id, 'nom_pays': nomPays};
  }
}
