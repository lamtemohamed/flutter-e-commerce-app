import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:gestion_app/backend/api_config/api_config.dart';
import 'package:gestion_app/models/login.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  Future<UserLogin> login(String email, String password) async {
    final response = await http.post(
      Uri.parse(ApiConfig.loginUrl),
      body: {'email': email, 'password': password},
    );

    if (response.statusCode == 201) {
      final jsonResponse = json.decode(response.body);
      print("la reponse a ete validé avec le bon email $jsonResponse");
      final userLogin = UserLogin.fromJson(jsonResponse);
      print("email verifié sans erreur $userLogin");

      // ✅ Stocker le token dans SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('access_token', userLogin.accessToken);

      return userLogin;
    } else {
      throw Exception('Échec de la connexion');
    }
  }

  static Future<List<UserLogin>> fetchUsers() async {
    final response = await http.get(Uri.parse(ApiConfig.loginUrl));
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      print("donnée envoyée avec succes $data");
      return data.map((item) => UserLogin.fromJson(item)).toList();
    } else {
      print("erreur du chargment ${response.body}");
      throw Exception("erreur du chargement");
    }
  }
}
