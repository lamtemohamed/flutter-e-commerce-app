import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gestion_app/models/cartItem_model.dart';
import 'package:gestion_app/models/product_model.dart';
import 'package:gestion_app/models/category_model.dart';
import 'package:gestion_app/backend/services/product_api.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ProductsPage extends StatefulWidget {
  final int userId;
  const ProductsPage({super.key, required this.userId});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  List<ProductModel> products = [];
  List<ProductModel> featuredProducts = [];
  List<CategoryModel> categories = [];
  List<CartItem> cart = [];
  int _selectedIndex = 0;
  final PageController _pageController = PageController(viewportFraction: 0.8);
  int _currentPage = 0;
  Timer? _timer;
  bool isLoading = true; // ✅ Indicateur de chargement

  @override
  void initState() {
    super.initState();
    _loadData();
    _startAutoSlider();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  void _startAutoSlider() {
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_currentPage < featuredProducts.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  // ✅ On charge produits + catégories ensemble
  Future<void> _loadData() async {
    try {
      final fetchedProducts = await ApiServiceProduct.fetchProducts();
      final fetchedCategories = await ApiServiceProduct.fetchCategories();

      print('Produits récupérés : ${fetchedProducts.length}');
      print('Catégories récupérées : ${fetchedCategories.length}');

      setState(() {
        products = fetchedProducts;
        categories = fetchedCategories;
        featuredProducts =
            fetchedProducts.where((p) => p.isVedette == true).toList();
        isLoading = false;
      });
    } catch (e) {
      print('Erreur chargement : $e');
      setState(() => isLoading = false);
    }
  }

  void _addToCart(ProductModel product) {
    setState(() {
      final existingItem = cart.firstWhere(
        (item) => item.product == product,
        orElse: () => CartItem(product: product, quantity: 0),
      );
      if (existingItem.quantity > 0) {
        existingItem.incrementQuantity();
      } else {
        cart.add(CartItem(product: product));
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.productName} ajouté au panier')),
    );
  }

  void _goToCart() {
    Navigator.pushNamed(
      context,
      '/product_add_to_cart',
      arguments: {'cartItems': cart, 'userId': widget.userId},
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<Widget> _widgetOptions() {
    return [_buildProductsPage(), _buildCommandePage(), _buildCartPage()];
  }

  Widget _buildProductsPage() {
    // ✅ Pendant le chargement → juste loader
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // ✅ Si les deux sont vides → message
    if (products.isEmpty && categories.isEmpty) {
      return const Center(
        child: Text(
          "Pas de produit ou de catégorie disponible actuellement. Veuillez patienter...",
          textAlign: TextAlign.center,
        ),
      );
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),

          // ─── Produits vedette ─────────────────────
          if (featuredProducts.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'Produits vedette',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 200,
              child: PageView.builder(
                controller: _pageController,
                itemCount: featuredProducts.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (ctx, i) {
                  final p = featuredProducts[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      clipBehavior: Clip.hardEdge,
                      child: CachedNetworkImage(
                        imageUrl: p.productImage,
                        fit: BoxFit.cover,
                        placeholder:
                            (_, __) => const Center(
                              child: CircularProgressIndicator(),
                            ),
                        errorWidget: (_, __, ___) => const Icon(Icons.error),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            // indicateurs
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(featuredProducts.length, (i) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        _currentPage == i
                            ? Colors.deepPurple
                            : Colors.grey[300],
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
          ],

          // ─── Produits par catégorie ───────────────────
          if (categories.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                "Produits par catégorie",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          const SizedBox(height: 10),

          ...categories.map((category) {
            final catProds =
                products
                    .where((p) => p.productCategory == category.id)
                    .toList();
            if (catProds.isEmpty) return const SizedBox();

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      category.nomCategorie,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 320,
                    child: PageView.builder(
                      controller: PageController(viewportFraction: 0.85),
                      itemCount: catProds.length,
                      itemBuilder: (ctx, idx) {
                        final prod = catProds[idx];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            clipBehavior: Clip.hardEdge,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                CachedNetworkImage(
                                  imageUrl: prod.productImage,
                                  height: 180,
                                  fit: BoxFit.cover,
                                  placeholder:
                                      (_, __) => const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                  errorWidget:
                                      (_, __, ___) => const Icon(Icons.error),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        prod.productName,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        prod.productDescription,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.grey,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          Text(
                                            '${prod.productPrice} Fcfa',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const Spacer(),
                                          ElevatedButton(
                                            onPressed: () => _addToCart(prod),
                                            child: const Text('Ajouter'),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }).toList(),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildCommandePage() {
    return const Center(child: Text("commande page"));
  }

  Widget _buildCartPage() {
    return const Center(child: Text('Cart Page'));
  }

  @override
  Widget build(BuildContext context) {
    print('User ID dans ProductsPage: ${widget.userId}');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produits'),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: _goToCart,
              ),
              if (cart.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.red,
                    child: Text(
                      '${cart.length}',
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: _widgetOptions().elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'mes commandes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
        ],
      ),
    );
  }
}
