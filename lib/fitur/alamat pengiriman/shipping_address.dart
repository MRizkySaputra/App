import 'package:app_abs/utils/app_textstyles.dart';
import 'package:flutter/material.dart';

class ShippingAddress extends StatelessWidget {
  const ShippingAddress({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Alamat Pengiriman',
          style: AppTextStyle.withColor(
            AppTextStyle.h3,
            isDark? Colors.white:Colors.black,
          ),
        ),
      ),
    );
  }
}