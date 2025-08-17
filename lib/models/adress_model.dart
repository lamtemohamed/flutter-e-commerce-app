class AdresseModel {
  final int? id;
  final int? userId; // ID de l'utilisateur
  final int paysId; // Relation avec le modèle Pays
  final String numeroTelephone;
  final String ville;

  AdresseModel({
    this.id,
    this.userId,
    required this.paysId,
    required this.numeroTelephone,
    required this.ville,
  });

  // Méthode pour convertir les données JSON en instance de AdresseModel
  factory AdresseModel.fromJson(Map<String, dynamic> json) {
    return AdresseModel(
      id: json['id'],
      userId: json['user'], // Lier l'ID de l'utilisateur
      paysId: int.tryParse(json['pays'].toString()) ?? 0, // Mapper le pays
      numeroTelephone: json['numero_telephone'],
      ville: json['ville'],
    );
  }

  // Méthode pour convertir une instance de AdresseModel en JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user': userId,
      'pays': paysId,
      'numero_telephone': numeroTelephone,
      'ville': ville,
    };
  }
}
