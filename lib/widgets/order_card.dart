import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class OrderCard extends StatelessWidget {
  final String orderId;
  final String date;
  final String total;
  final int productCount;
  final String status;

  const OrderCard({
    super.key,
    required this.orderId,
    required this.date,
    required this.total,
    required this.productCount,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.shopping_bag,
            color: AppTheme.primaryColor,
            size: 28,
          ),
        ),
        title: Text(
          'Commande $orderId',
          style: AppTheme.orderTitleStyle,
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$productCount produit${productCount > 1 ? 's' : ''} • $total',
                style: AppTheme.orderSubtitleStyle,
              ),
              const SizedBox(height: 2),
              Text(
                date,
                style: AppTheme.orderSubtitleStyle.copyWith(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: _getStatusColor(status).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            status,
            style: AppTheme.statusStyle(status),
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'en cours':
        return AppTheme.statusPending;
      case 'livré':
        return AppTheme.statusDelivered;
      case 'annulé':
        return AppTheme.statusCancelled;
      default:
        return Colors.grey;
    }
  }
}
