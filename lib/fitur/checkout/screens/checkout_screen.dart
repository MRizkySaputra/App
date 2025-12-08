import 'package:app_abs/fitur/checkout/widgets/checkout_bottom.dart';
import 'package:app_abs/fitur/checkout/widgets/order_summary_card.dart';
import 'package:app_abs/fitur/checkout/widgets/payment_method.dart';
import 'package:app_abs/fitur/checkout/widgets/address_card.dart';
import 'package:app_abs/fitur/order%20confirmation/screens/order_confirmation.dart';
import 'package:app_abs/utils/app_textstyles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: ()=> Get.back(),
          icon: Icon(
            Icons.arrow_back_ios,
            color: isDark? Colors.white : Colors.black,
          )
        ),
        title: Text(
          'Checkout',
          style: AppTextStyle.withColor(
            AppTextStyle.h3,
            isDark? Colors.white : Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(context, 'Alamat Pengiriman'),
            const SizedBox(height: 16),
            const AddressCard(),
            const SizedBox(height: 24),
            _buildSectionTitle(context, 'Metode Pembayaran'),
            const SizedBox(height: 16),
            const PaymentMethod(),
            const SizedBox(height: 24),
            _buildSectionTitle(context, 'Total Pesanan'),
            const SizedBox(height: 16),
            const OrderSummaryCard(),
          ],
        ),
      ),
      bottomNavigationBar: CheckoutBottom(
        totalAmount: 55500,
        onPlaceOrder: (){
          final orderNumber = 'ORD${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
          Get.to(()=> OrderConfirmationScreen(
            orderNumber: orderNumber,
            totalAmount: 55500,
          ));
        },
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title){
    return Text(
      title, 
      style: AppTextStyle.withColor(
        AppTextStyle.h3,
        Theme.of(context).textTheme.bodyLarge!.color!,
      ),
    );
  }
}