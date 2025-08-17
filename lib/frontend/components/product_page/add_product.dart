import 'dart:io';
import 'package:flutter/material.dart';
import 'package:gestion_app/frontend/components/colors/color.dart';
import 'package:gestion_app/models/category_model.dart';
import 'package:gestion_app/backend/services/product_api.dart';
import 'package:image_picker/image_picker.dart';
import 'package:gestion_app/models/product_model.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _prixController = TextEditingController();
  File? _image;

  bool _isVedette = false;

  int? _selectedCategoryId;
  final List<CategoryModel> _categories = [];
  @override
  void initState() {
    super.initState();
    _loadCategories(); // Charge les catégories dès que l'écran est initialisé
  }

  // Fonction pour charger les catégories depuis l'API
  Future<void> _loadCategories() async {
    try {
      final categories = await ApiServiceProduct.fetchCategories();
      setState(() {
        _categories.addAll(categories); // Ajoute les catégories récupérées
      });
    } catch (e) {
      // Gérer l'erreur si l'API échoue
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur de chargement des catégories: $e')),
      );
    }
  }

  Future<void> _imagePicker() async {
    final filePicked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (filePicked != null) {
      setState(() {
        _image = File(filePicked.path);
      });
    }
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate() && _image != null) {
      final product = ProductModel(
        id: 0,
        productName: _nomController.text,
        productDescription: _descriptionController.text,
        productPrice: double.parse(_prixController.text),
        productImage: '',
        isVedette: _isVedette,
        productCategory: _selectedCategoryId ?? 1,
        productRating: 5.0,
      );

      try {
        await ApiServiceProduct.addProduct(product, _image!);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Produit ajouté avec succès')),
        );
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Erreur lors de l\'ajout : $e')));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Veuillez remplir tous les champs et choisir une image',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajouter un produit")),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Colors.purpleAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/phone_sale2.jpg',
                    height: 200.0, // Ajuste la taille de l'image
                    width: 200.0,
                    fit: BoxFit.cover,
                  ),
                ),
                TextFormField(
                  controller: _nomController,
                  decoration: InputDecoration(
                    labelText: 'Nom du produit',
                    labelStyle: const TextStyle(color: Colors.white),
                    // ignore: deprecated_member_use
                    fillColor: AppColors.fieldColor,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) => value!.isEmpty ? 'Champ requis' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descriptionController,
                  decoration: InputDecoration(
                    labelText: 'Description',
                    labelStyle: const TextStyle(color: Colors.white),
                    // ignore: deprecated_member_use
                    fillColor: AppColors.fieldColor,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) => value!.isEmpty ? 'Champ requis' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _prixController,
                  decoration: InputDecoration(
                    labelText: 'Prix',
                    labelStyle: const TextStyle(color: Colors.white),
                    // ignore: deprecated_member_use
                    fillColor: AppColors.fieldColor,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) => value!.isEmpty ? 'Champ requis' : null,
                ),
                const SizedBox(height: 16),

                DropdownButtonFormField<int>(
                  decoration: const InputDecoration(labelText: 'Catégorie'),
                  value: _selectedCategoryId,
                  items:
                      _categories.map((category) {
                        return DropdownMenuItem<int>(
                          value: category.id,
                          child: Text(category.nomCategorie),
                        );
                      }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedCategoryId = value;
                    });
                  },
                  validator:
                      (value) =>
                          value == null ? 'Choisissez une catégorie' : null,
                ),

                // Switch pour isVedette
                SwitchListTile(
                  title: const Text('Produit Vedette'),
                  value: _isVedette,
                  onChanged: (bool value) {
                    setState(() {
                      _isVedette = value;
                    });
                  },
                  activeColor: Colors.pinkAccent,
                  activeTrackColor: Colors.pink,
                ),

                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: _imagePicker,
                  icon: const Icon(Icons.image, color: Colors.white),
                  label: const Text(
                    "Choisir une image",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                if (_image != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Image.file(_image!, height: 150),
                  ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Envoyer",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
