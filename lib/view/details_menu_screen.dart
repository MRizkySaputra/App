import 'package:app_abs/models/menu.dart';
import 'package:flutter/material.dart';
import 'package:app_abs/utils/app_textstyles.dart';
import 'package:intl/intl.dart';


class DetailsMenuScreen extends StatelessWidget {
  final Menu menu;
  const DetailsMenuScreen ({super.key, required this.menu});

  static final currencyFormatter = NumberFormat.currency(
    locale: 'id_ID', 
    symbol: 'Rp',     
    decimalDigits: 0, // Mengasumsikan harga adalah integer (misal: 12340)
  );

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenHeight = screenSize.height;
    final screenWidth = screenSize.width;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: ()=> Navigator.pop(context),
          icon: Icon(
            Icons.arrow_back,
            color: isDark? Colors.white : Colors.black,
          ),
        ),
        title: Text(
          'Details',
          style: AppTextStyle.withColor(
            AppTextStyle.h3,
            isDark? Colors.white : Colors.black
          ),
        ),
        actions: [
          IconButton(
            onPressed: ()=> 
            (
              context,
              menu.name,
              menu.description,
            ),
            icon: Icon(
              Icons.share,
              color: isDark? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 16/9,
                  child: Image.asset(
                    menu.imageUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  child: IconButton(
                    onPressed: (){},
                    icon: Icon(
                      menu.isFavorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                      color: menu.isFavorite
                      ? Theme.of(context).primaryColor
                      : (isDark? Colors.white : Colors.black),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: EdgeInsets.all(screenWidth * 0.04),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          menu.name,
                          style: AppTextStyle.withColor(
                            AppTextStyle.h2,
                            Theme.of(context).textTheme.headlineMedium!.color!,
                          ),
                        ),
                      ),
                      Text(
                        'Price: ${currencyFormatter.format(menu.price)}',
                        style: AppTextStyle.withColor(
                          AppTextStyle.h3,
                          Theme.of(context).textTheme.headlineMedium!.color!,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    menu.category,
                    style: AppTextStyle.withColor(
                      AppTextStyle.bodyMedium,
                      isDark ? Colors.grey[400]! : Colors.grey[600]!,
                    ),
                  ),
                  SizedBox(height: screenWidth * 0.03),
                  Text(
                    'Description',
                    style: AppTextStyle.withColor(
                      AppTextStyle.labelMedium,
                      Theme.of(context).textTheme.bodyLarge!.color!,
                    ),
                  ),
                  SizedBox(height: screenWidth * 0.01),
                  Text(
                    menu.description,
                    style: AppTextStyle.withColor(
                      AppTextStyle.bodySmall,
                      isDark ? Colors.grey[400]! : Colors.grey[600]!,
                    ),
                  ),
                ],
              ), 
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(screenWidth * 0.04),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: (){},
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      vertical: screenHeight * 0.02,
                    ),
                    side: BorderSide(
                      color: isDark? Colors.white70 : Colors.black,
                    ),
                  ),
                  child: Text(
                    'Add To Cart',
                    style: AppTextStyle.withColor(
                      AppTextStyle.buttonMedium,
                      Theme.of(context).textTheme.bodyLarge!.color!,
                    ),
                  ),
                ),
              ),
              SizedBox(width: screenWidth * 0.04),
              Expanded(
                child: ElevatedButton(
                  onPressed: (){},
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      vertical: screenHeight * 0.02,
                    ),
                    backgroundColor: Theme.of(context).primaryColor,
                  ),
                  child: Text(
                    'Order Now',
                    style: AppTextStyle.withColor(
                      AppTextStyle.buttonMedium,
                      Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Future<void> _shareProduct(
  //   BuildContext context,
  //   String productName,
  //   String description,
  // )async{
  //   final box = context.findRenderObject() as RenderBox?;

  //   const String shopLink = 'https://abs.com/product/ayam-bakar-pedas-manis';
  //   final String shareMessage = '$description\n\nOrder now at $shopLink';

  //   try{
  //     final ShareResault resault = await Share.share(
  //       shareMessage,
  //       subject: productName,
  //       sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
  //     );
  //     if(resault.status == ShareResaultStatus.success){
  //       debugPrint('Thank You for Sharing!');
  //     }
  //   }catch(e){
  //     debugPrint('Error Sharing: $e');
  //   }
  // }
}