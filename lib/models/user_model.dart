class UserModel {
  int? id;
  String nom;
  String prenom;
  String email;
  String username;
  String password;
  List<int>? roles; // ⬅️ rend le champ optionnel avec ?

  UserModel({
    this.id,
    required this.nom,
    required this.prenom,
    required this.email,
    required this.username,
    required this.password,
    this.roles, // ⬅️ plus obligatoire
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      nom: json['nom'],
      prenom: json['prenom'],
      email: json['email'],
      username: json['username'],
      password: json['password'],
      roles: json['roles'] != null ? List<int>.from(json['roles']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    final data = {
      'id': id,
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'username': username,
      'password': password,
    };
    if (roles != null) {
      data['roles'] = roles;
    }
    return data;
  }
}
