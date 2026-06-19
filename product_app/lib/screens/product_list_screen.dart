import 'package:flutter/material.dart';
import 'package:product_app/models/product.dart';
import 'package:product_app/presentation/pages/login_page.dart';
import 'package:product_app/services/product_service.dart';
import 'package:product_app/session/session_controller.dart';
import 'package:product_app/widgets/product_card.dart';
import 'package:product_app/screens/product_detail_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final ProductService _service = ProductService();
  late Future<List<Product>> _futureProducts;
  final SessionController _sessionController = SessionController.instance;
  final Set<int> _favoriteProductIds = <int>{};

  @override
  void initState() {
    super.initState();
    _futureProducts = _service.getProducts();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _sessionController.isLoggedIn) {
        return;
      }
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (Route<dynamic> route) => false,
      );
    });
  }

  void _reloadProducts() {
    setState(() {
      _futureProducts = _service.getProducts();
    });
  }

  void _logout() {
    _sessionController.logout();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (Route<dynamic> route) => false,
    );
  }

  void _toggleFavorite(int productId) {
    setState(() {
      if (_favoriteProductIds.contains(productId)) {
        _favoriteProductIds.remove(productId);
      } else {
        _favoriteProductIds.add(productId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = _sessionController.user;
    if (user == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Olá, ${user.firstName}'),
        actions: [
          IconButton(
            tooltip: 'Sair',
            onPressed: _logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: FutureBuilder<List<Product>>(
        future: _futureProducts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Erro: ${snapshot.error}'),
            );
          }

          final products = snapshot.data ?? [];
          if (products.isEmpty) {
            return const Center(child: Text('Nenhum produto encontrado'));
          }

          return RefreshIndicator(
            onRefresh: () async => _reloadProducts(),
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                final isFavorite = _favoriteProductIds.contains(product.id);
                return ProductCard(
                  product: product,
                  isFavorite: isFavorite,
                  onFavoriteToggle: () => _toggleFavorite(product.id),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailScreen(
                          productId: product.id,
                          isFavorite: isFavorite,
                          onFavoriteChanged: (_) => _toggleFavorite(product.id),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
