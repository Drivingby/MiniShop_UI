import 'package:flutter/material.dart';
import '../widgets/order_card.dart';
import '../theme/app_theme.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  // Static order data
  static final List<Map<String, dynamic>> orders = [
    {
      'id': '#001',
      'date': '2026-01-10',
      'total': '50 000 FCFA',
      'productCount': 2,
      'status': 'En cours',
    },
    {
      'id': '#002',
      'date': '2026-01-08',
      'total': '850 000 FCFA',
      'productCount': 1,
      'status': 'Livré',
    },
    {
      'id': '#003',
      'date': '2026-01-05',
      'total': '145 000 FCFA',
      'productCount': 3,
      'status': 'En cours',
    },
    {
      'id': '#004',
      'date': '2025-12-28',
      'total': '220 000 FCFA',
      'productCount': 1,
      'status': 'Livré',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Commandes'),
      ),
      body: Column(
        children: [
          // Orders List
          Expanded(
            child: orders.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.shopping_bag_outlined,
                          size: 80,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Aucune commande',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: orders.length,
                    itemBuilder: (context, index) {
                      final order = orders[index];
                      return OrderCard(
                        orderId: order['id'] as String,
                        date: order['date'] as String,
                        total: order['total'] as String,
                        productCount: order['productCount'] as int,
                        status: order['status'] as String,
                      );
                    },
                  ),
          ),
          // Place Order Button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Fonctionnalité à venir...'),
                        duration: Duration(seconds: 2),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Passer une nouvelle commande',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
