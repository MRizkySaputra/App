import 'package:app_abs/fitur/checkout/screens/checkout_screen.dart';
import 'package:app_abs/models/menu.dart';
import 'package:app_abs/services/cart_service.dart';
import 'package:app_abs/utils/app_textstyles.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);

  String _formatCurrency(num price) => _currencyFormatter.format(price).replaceAll(' ', '');

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios, color: isDark ? Colors.white : Colors.black),
        ),
        title: Text(
          'Keranjang',
          style: AppTextStyle.withColor(AppTextStyle.h3, isDark ? Colors.white : Colors.black),
        ),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: CartService.userCartStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.shopping_cart_outlined, size: 72, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text('Keranjang kamu masih kosong', style: TextStyle(color: Colors.grey[600])),
                ],
              ),
            );
          }

          final docs = snapshot.data!.docs;
          final menus = docs.map((doc) {
            final data = doc.data();
            return Menu(
              id: data['menuId'] ?? '',
              name: data['name'] ?? '',
              category: data['category'] ?? '',
              price: (data['price'] ?? 0.0).toDouble(),
              images: List<String>.from(data['images'] ?? []),
              primaryImage: data['primaryImage'] ?? '',
              description: data['description'] ?? '',
              currency: 'Rp',
              stock: 0,
              isActive: true,
              isFeatured: false,
              isOnSale: false,
              rating: 0.0,
              reviewCount: 0,
              tags: const [],
              details: const {},
            );
          }).toList();

          final total = docs.fold<double>(
            0.0,
            (sum, doc) =>
                sum +
                ((doc.data()['price'] ?? 0.0) *
                    (CartService.safeInt(doc.data()['quantity']))),
          );

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data();
                    return _buildCartItem(context, data);
                  },
                ),
              ),
              _buildCartSummary(context, docs.length, total),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCartItem(BuildContext context, Map<String, dynamic> data) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final quantity = CartService.safeInt(data['quantity']);
    final price = (data['price'] ?? 0.0).toDouble();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black : Colors.grey.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
            child: Image.network(
              data['primaryImage'] ?? '',
              width: 100,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, _, __) =>
                  Container(width: 100, height: 100, color: Colors.grey[300], child: const Icon(Icons.image)),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data['name'] ?? '', style: AppTextStyle.withWeight(AppTextStyle.bodyLarge, FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_formatCurrency(price), style: AppTextStyle.withColor(AppTextStyle.h3, Theme.of(context).primaryColor)),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: quantity > 1
                                ? () => CartService.updateQuantity(data['menuId'], quantity - 1)
                                : () => CartService.removeFromCart(data['menuId']),
                          ),
                          Text(quantity.toString(),
                              style: AppTextStyle.withColor(AppTextStyle.bodyLarge, Theme.of(context).textTheme.bodyLarge!.color!)),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () => CartService.updateQuantity(data['menuId'], quantity + 1),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartSummary(BuildContext context, int count, double total) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total ($count Menu)',
                  style: AppTextStyle.withColor(AppTextStyle.bodyMedium, Theme.of(context).textTheme.bodyLarge!.color!)),
              Text(_formatCurrency(total), style: AppTextStyle.withColor(AppTextStyle.h2, Theme.of(context).primaryColor)),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Get.to(() => const CheckoutScreen()),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text('Bayar', style: AppTextStyle.withColor(AppTextStyle.buttonMedium, Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
