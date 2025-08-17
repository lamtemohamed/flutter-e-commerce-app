import 'package:flutter/material.dart';
import 'package:gestion_app/backend/services/user_api.dart';
import 'package:gestion_app/frontend/components/product_page/adress_page.dart';
import 'package:gestion_app/models/cartItem_model.dart';
import 'package:gestion_app/models/user_model.dart';

class RegisterScreen extends StatefulWidget {
  final List<CartItem> cartItems;

  const RegisterScreen({super.key, required this.cartItems});

  @override
  // ignore: library_private_types_in_public_api
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _obscureText = true;

  void _registerUser() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final user = UserModel(
        nom: _nomController.text,
        prenom: _prenomController.text,
        email: _emailController.text,
        username: _usernameController.text,
        password: _passwordController.text,
      );

      try {
        print("Inscription en cours : $user");

        // ⚠️ Important : Assure-toi que cette méthode retourne l'ID
        final userId = await UserService().postUser(user);

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Inscription réussie')));

        // ✅ Redirection après succès
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) =>
                    AddressPage(cartItems: widget.cartItems, userId: userId),
          ),
        );
      } catch (e) {
        print("Échec de l'inscription : $e");
        String errorMessage = 'Erreur lors de l\'inscription.';
        final errorStr = e.toString().toLowerCase();
        if (errorStr.contains('username')) {
          errorMessage =
              "Ce nom d'utilisateur est déjà utilisé. Veuillez en choisir un autre.";
        } else if (errorStr.contains("email")) {
          errorMessage =
              'Cet email est déja utilisé. Veuillez choisir un autres';
        }
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(errorMessage)));
      } finally {
        setState(() => _isLoading = false);
      }
    }
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword ? _obscureText : false,
        validator: (value) => value!.isEmpty ? 'Veuillez entrer $label' : null,
        decoration: InputDecoration(
          labelText: label,
          suffixIcon:
              isPassword
                  ? IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed:
                        () => setState(() {
                          _obscureText = !_obscureText;
                        }),
                  )
                  : null,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey[100],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal[50],
      appBar: AppBar(title: const Text('Créer un compte')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildTextField(label: 'Nom', controller: _nomController),
                _buildTextField(label: 'Prénom', controller: _prenomController),
                _buildTextField(label: 'Email', controller: _emailController),
                _buildTextField(
                  label: 'Nom d\'utilisateur',
                  controller: _usernameController,
                ),
                _buildTextField(
                  label: 'Mot de passe',
                  controller: _passwordController,
                  isPassword: true,
                ),
                const SizedBox(height: 20),
                _isLoading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 30,
                        ),
                        backgroundColor: Colors.teal,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: _registerUser,
                      child: const Text(
                        'S\'inscrire et continuer',
                        style: TextStyle(fontSize: 18),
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
