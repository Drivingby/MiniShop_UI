import 'package:flutter/material.dart';
import '../widgets/product_card.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  // Static product data
  static final List<Map<String, dynamic>> products = [
    {
      'name': 'Chaussures Sport Nike',
      'price': '25 000 FCFA',
      'image': 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500',
    },
    {
      'name': 'MacBook Pro M3',
      'price': '1 500 000 FCFA',
      'image': 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500',
    },
    {
      'name': 'AirPods Pro',
      'price': '180 000 FCFA',
      'image': 'https://images.unsplash.com/photo-1606841837239-c5a1a4a07af7?w=500',
    },
    {
      'name': 'Samsung Galaxy Watch',
      'price': '120 000 FCFA',
      'image': 'https://images.unsplash.com/photo-1579586337278-3befd40fd17a?w=500',
    },
    {
      'name': 'Sony WH-1000XM5',
      'price': '220 000 FCFA',
      'image': 'https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?w=500',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MiniShop'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ProductCard(
            name: product['name'] as String,
            price: product['price'] as String,
            imageUrl: product['image'] as String,
            onAddToCart: () {
              // Show a snackbar when adding to cart
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${product['name']} ajouté au panier'),
                  duration: const Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
