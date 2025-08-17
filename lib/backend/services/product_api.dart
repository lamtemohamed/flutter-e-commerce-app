import 'dart:convert';
import 'dart:io';

import 'package:gestion_app/backend/api_config/api_config.dart';
import 'package:gestion_app/models/category_model.dart';
import 'package:gestion_app/models/product_model.dart';
import 'package:http/http.dart' as http;

class ApiServiceProduct {
  static Future<void> addProduct(ProductModel product, File imageFile) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse(ApiConfig.productsUrl),
    );

    // Ajouter les champs texte
    request.fields['nom_produit'] = product.productName;
    request.fields['description_produit'] = product.productDescription;
    request.fields['prix_produit'] = product.productPrice.toString();
    request.fields['is_vedette'] = product.isVedette.toString();
    request.fields['foreign_key_category'] = product.productCategory.toString();

    // Ajouter le fichier image
    request.files.add(
      await http.MultipartFile.fromPath('image_produit', imageFile.path),
    );

    // Envoyer la requête
    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 201) {
      print('Produit ajouté avec succès');
    } else {
      print('Erreur : ${response.statusCode}');
      print('Réponse : ${response.body}'); // Cela peut donner plus d'infos
      throw Exception("Échec de l'envoi");
    }
  }

  static Future<List<ProductModel>> fetchProducts() async {
    final response = await http.get(Uri.parse(ApiConfig.productsUrl));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => ProductModel.fromJson(json)).toList();
    } else {
      throw Exception(
        'Failed to load products. Status code: ${response.statusCode}',
      );
    }
  }

  // Méthode pour récupérer les catégories
  static Future<List<CategoryModel>> fetchCategories() async {
    final response = await http.get(
      Uri.parse(ApiConfig.categoryUrl),
    ); // URL de l'API Django pour les catégories

    if (response.statusCode == 200) {
      final List data = json.decode(response.body); // Décoder la réponse JSON
      return data
          .map((e) => CategoryModel.fromJson(e))
          .toList(); // Convertir en liste de modèles Category
    } else {
      throw Exception("Erreur lors du chargement des catégories");
    }
  }
}
