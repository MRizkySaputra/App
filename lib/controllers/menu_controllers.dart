import 'package:app_abs/services/menu_firestore_service.dart';
import 'package:get/get.dart';
import 'package:app_abs/models/menu.dart';

class MenuControllers extends GetxController {
  final RxList<Menu> _allMenu = <Menu>[].obs;
  final RxList<Menu> _filteredMenu = <Menu>[].obs;
  final RxList<Menu> _featuredMenu = <Menu>[].obs;
  final RxList<Menu> _saleMenu = <Menu>[].obs;
  final RxList<String> _categories = <String>[].obs;
  final RxBool _isLoading = false.obs;
  final RxBool _hasError = false.obs;
  final RxString _errorMessage = ''.obs;
  final RxString _selectedCategory = 'Semua'.obs;
  final RxString _searchQuery = ''.obs;

  List<Menu> get allMenu => _allMenu.toList();
  List<Menu> get filteredMenu => _filteredMenu.toList();
  List<Menu> get featuredMenu => _featuredMenu.toList();
  List<Menu> get saleMenu => _saleMenu.toList();
  List<String> get categories => _categories.toList();
  bool get isLoading => _isLoading.value;
  bool get hasError => _hasError.value;
  String get errorMessage => _errorMessage.value;
  String get selectedCategory => _selectedCategory.value;
  String get searchQuery => _searchQuery.value;

  @override
  void onInit() {
    super.onInit();
    _selectedCategory.value = 'Semua';
    loadMenu();
  }

  Future<void> loadMenu() async {
    _isLoading.value = true;
    _hasError.value = false;
    _errorMessage.value = '';

    try {
      final menu = await MenuFirestoreService.getAllMenu();
      _allMenu.value = menu;
      _filteredMenu.value = menu;

      await _loadFeaturedMenu();
      await _loadSaleMenu();
      await _loadCategory();
    } catch (e) {
      _hasError.value = true;
      _errorMessage.value = 'Failed to load menu: $e';
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> _loadFeaturedMenu() async {
    try {
      final featured = await MenuFirestoreService.getFeaturedMenu();
      _featuredMenu.value = featured;
    } catch (e) {
      print('Error loading featured menu: $e');
    }
  }

  Future<void> _loadSaleMenu() async {
    try {
      final sale = await MenuFirestoreService.getSaleMenu();
      _saleMenu.value = sale;
    } catch (e) {
      print('Error loading sale menu: $e');
    }
  }

  Future<void> _loadCategory() async {
    try {
      final categories = await MenuFirestoreService.getAllCategories();

      _categories.value = ['Semua', ...categories];
    } catch (e) {
      print('Error loading categories: $e');
      _categories.value = ['Semua'];
    }
  }

  void filterByCategory(String category) {
    _selectedCategory.value = category;
    _applyFilters();
    update();
  }

  void searchMenu(String query) {
    _searchQuery.value = query;
    _applyFilters();
    update();
  }

  void resetFilters() {
    _selectedCategory.value = 'Semua';
    _searchQuery.value = '';
    _filteredMenu.value = _allMenu;
    update();
  }

  void _applyFilters() {
    List<Menu> filtered = List.from(_allMenu);
    if (_selectedCategory.value != 'Semua' &&
        _selectedCategory.value.isNotEmpty) {
      final selectedCat = _selectedCategory.value.toLowerCase();
      filtered = filtered.where((menu) {
        final menuCat = menu.category.toLowerCase();
        return menuCat.contains(selectedCat);
      }).toList();

      print('Filtering by category: ${_selectedCategory.value}');
      print('Found ${filtered.length} menu in category');
      print(
        'Available categories in menu: ${_allMenu.map((p) => p.category).toSet()}',
      );
    } else {
      print('Showing all menu: ${_allMenu.length}');
    }

    if (_searchQuery.value.isNotEmpty) {
      final query = _searchQuery.value.toLowerCase();
      filtered = filtered.where((menu) {
        return menu.name.toLowerCase().contains(query) ||
            menu.category.toLowerCase().contains(query) ||
            menu.description.toLowerCase().contains(query);
      }).toList();
    }

    _filteredMenu.value = filtered;
    print('Total filtered menu: ${_filteredMenu.length}');
  }

  Future<List<Menu>> getMenuByCategory(String category) async {
    try {
      return await MenuFirestoreService.getMenuByCategory(category);
    } catch (e) {
      print('Error getting menu by category: $e');
      return [];
    }
  }

  Future<List<Menu>> searchMenuInFirestore(String searchTerm) async {
    try {
      return await MenuFirestoreService.searchMenu(searchTerm);
    } catch (e) {
      print('Error searching menu: $e');
      return [];
    }
  }

  Future<Menu?> getMenuById(String menuId) async {
    try {
      return await MenuFirestoreService.getMenuById(menuId);
    } catch (e) {
      print('Error getting menu by ID: $e');
      return null;
    }
  }

  Future<void> refreshMenu() async {
    await loadMenu();
  }

  void clearFilters() {
    _selectedCategory.value = 'Semua';
    _searchQuery.value = '';
    _filteredMenu.value = _allMenu;
  }

  List<Menu> getDisplayMenu() {
    if (_selectedCategory.value == 'Semua') {
      return _allMenu;
    }
    return _filteredMenu;
  }
}
