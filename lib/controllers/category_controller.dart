import 'package:app_abs/services/category_firestore_service.dart';
import 'package:get/get.dart';
import 'package:app_abs/models/category.dart';

class CategoryController extends GetxController {
  final RxList<Category> _categories = <Category>[].obs;
  final RxBool _isLoading = false.obs;
  final RxBool _hasError = false.obs;
  final RxString _errorMessage = ''.obs;
  final Rx<Category?> _selectedCategory = Rx<Category?>(null);

  List<Category> get categories => _categories;
  bool get isLoading => _isLoading.value;
  bool get hasError => _hasError.value;
  String get errorMessage => _errorMessage.value;
  Category? get selectedCategory => _selectedCategory.value;

  List<String> get categoryNames {
    final names = ['Semua'];
    names.addAll(_categories.map((category) => category.displayName));
    return names;
  }

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  Future<void> loadCategories() async {
    _isLoading.value = true;
    _hasError.value = false;

    try {
      final categories = await CategoryFirestoreService.getAllCategories();
      _categories.value = categories;
    } catch (e) {
      _hasError.value = true;
      _errorMessage.value = 'Failed to load categories. Please try again.';
      print('Error loading categories: $e');

      _categories.value = [];
    } finally {
      _isLoading.value = false;
    }
  }

  void setSelectedCategory(String categoryName) {
    if (categoryName == 'Semua') {
      _selectedCategory.value = null;
    } else {
      final category = categories.firstWhereOrNull(
        (cat) => cat.displayName == categoryName || cat.name == categoryName,
      );
      _selectedCategory.value = category;
    }
    update();
  }

  Category? getCategoryByName(String categoryName) {
    return categories.firstWhereOrNull(
      (cat) => cat.displayName == categoryName || cat.name == categoryName,
    );
  }

  Future<Category?> getCategoryById(String categoryId) async {
    try {
      return await CategoryFirestoreService.getCategoryById(categoryId);
    } catch (e) {
      print('Error getting category by ID: $e');
      return null;
    }
  }

  Future<void> refreshCategories() async {
    await loadCategories();
  }

  String get selectedCategoryName {
    return _selectedCategory.value?.displayName ?? 'Semua Kategori';
  }

  bool isCategorySelected(String categoryName) {
    if (categoryName == 'Semua') {
      return _selectedCategory.value == null;
    }

    return _selectedCategory.value?.displayName == categoryName ||
        _selectedCategory.value?.name == categoryName;
  }

  String get selectedCategoryDisplayName {
    return _selectedCategory.value?.displayName ?? 'Semua';
  }

  List<String> getCategoriesWithFallback() {
    if (_categories.isNotEmpty) {
      return categoryNames;
    } else {
      return ['Semua', 'Ayam', 'Ikan', 'Minuman', 'Pelengkap'];
    }
  }
}
