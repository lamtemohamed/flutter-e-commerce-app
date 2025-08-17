class ProductModel {
  final int? id;
  final String productName;
  final String productDescription;
  final double productPrice;
  final String productImage;
  final bool isVedette;
  final int productCategory;
  final double productRating;

  ProductModel({
    this.id,
    required this.productName,
    required this.productDescription,
    required this.productPrice,
    required this.productImage,
    required this.isVedette,
    required this.productCategory,
    required this.productRating,
  });

  //convertir le json en objet dart
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      productName: json['nom_produit'] ?? '',
      productDescription: json['description_produit'] ?? '',
      productPrice: double.tryParse(json['prix_produit'].toString()) ?? 0.0,
      productImage: json['image_produit'] ?? '',
      isVedette: json['is_vedette'] ?? false,
      productCategory:
          int.tryParse(json['foreign_key_category'].toString()) ?? 0,
      productRating:
          double.tryParse(json['productRating']?.toString() ?? '0') ?? 0.0,
    );
  }

  //convertir objet en json
  Map<String, dynamic> toJson() {
    return {
      'nom_produit': productName,
      'description_produit': productDescription,
      'prix_produit': productPrice.toString(),
      'image_produit': productImage,
      'is_vedette': isVedette,
      'foreign_key_category': productCategory,
    };
  }
}
