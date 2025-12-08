import 'package:app_abs/controllers/category_controller.dart';
import 'package:app_abs/controllers/menu_controllers.dart';
import 'package:app_abs/utils/app_textstyles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Category extends StatefulWidget {
  const Category({super.key});

  @override
  State<Category> createState() => _CategoryState();
}

class _CategoryState extends State<Category> {

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GetBuilder<MenuControllers>(
      builder: (menuController) {
        final categoryController = Get.find<CategoryController>();
        if (categoryController.isLoading) {
          return const SizedBox(
            height: 50,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (categoryController.hasError) {
          return SizedBox(
            height: 50,
            child: Center(
              child: Text(
                'Failed to load categories',
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
              ),
            ),
          );
        }

        final categories = categoryController.getCategoriesWithFallback();

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: List.generate(
              categories.length,
              (index) => Padding(
                padding: EdgeInsets.only(right: 12),
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: ChoiceChip(
                    label: Text(
                      categories[index],
                      style: AppTextStyle.withColor(
                        menuController.selectedCategory == categories[index]
                            ? AppTextStyle.withWeight(
                                AppTextStyle.bodySmall,
                                FontWeight.w600,
                              )
                            : AppTextStyle.bodySmall,
                        menuController.selectedCategory == categories[index]
                            ? Colors.white
                            : isDark
                            ? Colors.grey[300]!
                            : Colors.grey[600]!,
                      ),
                    ),
                    selected: menuController.selectedCategory == categories[index],
                    onSelected: (bool selected) {
                      if (selected) {
                        categoryController.setSelectedCategory(categories[index]);
                        menuController.filterByCategory(categories[index]);
                      }
                    },
                    selectedColor: Theme.of(context).primaryColor,
                    backgroundColor: isDark
                        ? Colors.grey[800]
                        : Colors.grey[100],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: menuController.selectedCategory == categories[index] ? 2 : 0,
                    pressElevation: 0,
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    labelPadding: EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 1,
                    ),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    side: BorderSide(
                      color: menuController.selectedCategory == categories[index]
                          ? Colors.transparent
                          : isDark
                          ? Colors.grey[700]!
                          : Colors.grey[300]!,
                      width: 1,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
