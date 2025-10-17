import 'package:app_abs/utils/app_textstyles.dart';
import 'package:app_abs/fitur/widgets/category.dart';
import 'package:app_abs/fitur/widgets/filterbottom_sheet.dart';
import 'package:app_abs/fitur/widgets/menu_grid.dart';
import 'package:flutter/material.dart';

class ShoppingScreen extends StatelessWidget {
  const ShoppingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Shopping',
          style: AppTextStyle.withColor(
            AppTextStyle.h3,
            isDark? Colors.white : Colors.black,
          ),
        ),
        actions: [
          IconButton(
            onPressed: (){},
            icon: Icon(
              Icons.search,
              color: isDark? Colors.white : Colors.black,
            ),
          ),

          IconButton(
            onPressed: ()=> FilterBottomSheet.show(context),
            icon: Icon(
              Icons.filter_list,
              color: isDark? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
      body: const Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 16),
            child: Category(),
          ),
          Expanded(
            child: MenuGrid(),
          ),
        ],
      ),
    );
  }
}