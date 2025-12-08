import 'package:app_abs/models/menu.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MenuFirestoreService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String _menuCollection = 'menu';

  static Future<List<Menu>> getAllMenu() async {
    try {
      final querySnapshot = await _firestore
          .collection(_menuCollection)
          .where('isActive', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs.map((doc) {
        return Menu.fromFirestore(doc.data(), doc.id);
      }).toList();
    } catch (e) {
      print('Error fetching menu: $e');
      return [];
    }
  }

  static Future<List<Menu>> getMenuByCategory(String category) async {
    try {
      final querySnapshot = await _firestore
          .collection(_menuCollection)
          .where('isActive', isEqualTo: true)
          .where('category', isEqualTo: category)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs.map((doc) {
        return Menu.fromFirestore(doc.data(), doc.id);
      }).toList();
    } catch (e) {
      print('Error fetching menu by category: $e');
      return [];
    }
  }

  static Future<List<Menu>> getFeaturedMenu() async {
    try {
      final querySnapshot = await _firestore
          .collection(_menuCollection)
          .where('isActive', isEqualTo: true)
          .where('isFeatured', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .limit(4)
          .get();

      return querySnapshot.docs.map((doc) {
        return Menu.fromFirestore(doc.data(), doc.id);
      }).toList();
    } catch (e) {
      print('Error fetching featured menu: $e');
      return [];
    }
  }

  static Future<List<Menu>> getSaleMenu() async {
    try {
      final querySnapshot = await _firestore
          .collection(_menuCollection)
          .where('isActive', isEqualTo: true)
          .where('isOnSale', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .limit(10)
          .get();

      return querySnapshot.docs.map((doc) {
        return Menu.fromFirestore(doc.data(), doc.id);
      }).toList();
    } catch (e) {
      print('Error fetching sale menu: $e');
      return [];
    }
  }

  static Future<List<Menu>> searchMenu(String searchTerm) async {
    try {
      final querySnapshot = await _firestore
          .collection(_menuCollection)
          .where('isActive', isEqualTo: true)
          .where('searchKeywords', arrayContains: searchTerm.toLowerCase())
          .get();

      return querySnapshot.docs.map((doc) {
        return Menu.fromFirestore(doc.data(), doc.id);
      }).toList();
    } catch (e) {
      print('Error searching menu: $e');
      return [];
    }
  }

  static Future<Menu?> getMenuById(String menuId) async {
    try {
      final doc = await _firestore
          .collection(_menuCollection)
          .doc(menuId)
          .get();
      if (doc.exists) {
        return Menu.fromFirestore(doc.data()!, doc.id);
      }
      return null;
    } catch (e) {
      print('Error fetching product by ID: $e');
      return null;
    }
  }

  static Stream<List<Menu>> getMenuStream() {
    return _firestore
        .collection(_menuCollection)
        .where('isActive', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return Menu.fromFirestore(doc.data(), doc.id);
          }).toList();
        });
  }

  static Future<List<Menu>> getMenuByPriceRange({
    required double minPrice,
    required double maxPrice,
  }) async {
    try {
      final querySnapshot = await _firestore
          .collection(_menuCollection)
          .where('isActive', isEqualTo: true)
          .where('price', isGreaterThanOrEqualTo: minPrice)
          .where('price', isLessThanOrEqualTo: maxPrice)
          .orderBy('price')
          .get();
      return querySnapshot.docs.map((doc) {
        return Menu.fromFirestore(doc.data(), doc.id);
      }).toList();
    } catch (e) {
      print('Error fetching products by price range: $e');
      return [];
    }
  }

  static Future<List<String>> getAllCategories() async {
    try {
      final querySnapshot = await _firestore
          .collection(_menuCollection)
          .where('isActive', isEqualTo: true)
          .get();

      final categories = <String>{};
      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        if (data['category'] != null) {
          categories.add(data['category'] as String);
        }
      }
      return categories.toList()..sort();
    } catch (e) {
      print('Error fetching categories: $e');
      return [];
    }
  }
}
