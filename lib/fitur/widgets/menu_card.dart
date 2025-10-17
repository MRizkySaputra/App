import 'package:app_abs/utils/app_textstyles.dart';
import 'package:flutter/material.dart';
import 'package:app_abs/models/menu.dart';
import 'package:intl/intl.dart';

class MenuCard extends StatelessWidget {
  final Menu menu;
  const MenuCard({super.key, required this.menu});

  static final _currencyFormatter = NumberFormat.currency(
    locale: 'id_ID', 
    symbol: 'Rp',     
    decimalDigits: 0,
  );

  String _formatPrice(int price) {

    return _currencyFormatter.format(price).replaceAll(' ', ''); 
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      constraints: BoxConstraints(
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.3): Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 16/10, 
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  child: Image.asset(
                    menu.imageUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: IconButton(
                  icon: Icon(
                    menu.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: menu.isFavorite ?
                    Theme.of(context).primaryColor:
                    isDark ? Colors.grey[400]: Colors.grey,
                  ),
                  onPressed: (){},
                ), 
              ),
              if (menu.oldPrice != null)
              Positioned(
                left: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(4)
                  ),
                  child: Text(
                    '${calculateDiscount(menu.price, menu.oldPrice!)}% OFF',
                    style: AppTextStyle.withColor(AppTextStyle.withWeight(
                      AppTextStyle.bodySmall,
                      FontWeight.bold),Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(screenWidth * 0.02),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  menu.name,
                  style: AppTextStyle.withColor(
                    AppTextStyle.withWeight(
                      AppTextStyle.h3,
                      FontWeight.bold),
                      Theme.of(context).textTheme.bodyLarge!.color!,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: screenWidth * 0.01),
                Text(
                  menu.category,
                  style: AppTextStyle.withColor(AppTextStyle.bodyMedium,
                  isDark ? Colors.grey[400]! : Colors.grey[600]!,
                  ),
                ),
                SizedBox(height: screenWidth * 0.01),
                Row(
                  children: [
                    Text(
                      _formatPrice(menu.price),
                      style: AppTextStyle.withColor(
                        AppTextStyle.withWeight(
                          AppTextStyle.bodyLarge, FontWeight.bold
                        ),
                        Theme.of(context).textTheme.bodyLarge!.color!,
                      ),
                    ),
                    if (menu.oldPrice != null)...[
                      SizedBox(width: screenWidth * 0.01),
                      Text(
                        _formatPrice(menu.oldPrice!),
                        style: AppTextStyle.withColor(
                          AppTextStyle.bodySmall,
                          isDark? Colors.grey[400]! : Colors.grey[600]!,
                        ).copyWith(
                          decoration: TextDecoration.lineThrough,
                        )
                      ),
                    ],
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  int calculateDiscount(int currentPrice, int oldPrice){
    return (((oldPrice -currentPrice)/oldPrice)*100).round();
  }
}
