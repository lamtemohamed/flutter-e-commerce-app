import 'dart:convert';

import 'package:gestion_app/backend/api_config/api_config.dart';
import 'package:gestion_app/models/user_model.dart';
import 'package:http/http.dart' as http;

class UserService {
  Future<int> postUser(UserModel user) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.registerUrl),
        headers: {'Content-type': 'application/json'},
        body: jsonEncode(user.toJson()),
      );
      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);
        print("donnée envoyées avec succes $data");

        return data['id'];
      } else {
        throw Exception('Erreur d\'envoi de données : ${response.body}');
      }
    } catch (e) {
      throw Exception("Erreur lors de l'inscription de l'utilisateur : $e");
    }
  }

  //get all users
  Future<List<UserModel>> getUser() async {
    final response = await http.get(Uri.parse(ApiConfig.registerUrl));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      print("utilisateur recuperé $data");
      return data.map((e) => UserModel.fromJson(e)).toList();
    } else {
      throw ("echec de recuperation du user");
    }
  }
}
