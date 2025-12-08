import 'package:app_abs/models/category.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CategoryFirestoreService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String _categoriesCollection = 'categories';

  static Future<List<Category>> getAllCategories() async {
    try {
      final querySnapshot = await _firestore
          .collection(_categoriesCollection)
          .where('isActive', isEqualTo: true)
          .orderBy('sortOrder')
          .orderBy('displayName')
          .get();

      return querySnapshot.docs.map((doc) {
        return Category.fromFirestore(doc.data(), doc.id);
      }).toList();
    } catch (e) {
      print('Error fetching categories: $e');
      return [];
    }
  }

  static Future<Category?> getCategoryById(String categoryId) async {
    try {
      final doc = await _firestore
          .collection(_categoriesCollection)
          .doc(categoryId)
          .get();

      if (doc.exists) {
        return Category.fromFirestore(doc.data()!, doc.id);
      }
    } catch (e) {
      print('Error fetching category by ID: $e');
    }
    return null;
  }

  Future<Category?> getCategoryByName(String categoryName) async {
    try {
      final querySnapshot = await _firestore
          .collection(_categoriesCollection)
          .where('name', isEqualTo: categoryName)
          .where('isActive', isEqualTo: true)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final doc = querySnapshot.docs.first;
        return Category.fromFirestore(doc.data(), doc.id);
      }
    } catch (e) {
      print('Error fetching category by name: $e');
    }
    return null;
  }

  static Stream<List<Category>> getCategoriesStream() {
    return _firestore
        .collection(_categoriesCollection)
        .where('isActive', isEqualTo: true)
        .orderBy('sortOrder')
        .orderBy('displayName')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return Category.fromFirestore(doc.data(), doc.id);
          }).toList();
        });
  }

  static Future<bool> createCategory(Category category) async {
    try {
      final data = category.toFirestore();
      data['createdAt'] = FieldValue.serverTimestamp();

      await _firestore
          .collection(_categoriesCollection)
          .doc(category.id)
          .set(data);

      return true;
    } catch (e) {
      print('Error creating category: $e');
      return false;
    }
  }

  Future<bool> updateCategory(
    String categoryId,
    Map<String, dynamic> data,
  ) async {
    try {
      data['updatedAt'] = FieldValue.serverTimestamp();

      await _firestore
          .collection(_categoriesCollection)
          .doc(categoryId)
          .update(data);

      return true;
    } catch (e) {
      print('Error updating category: $e');
      return false;
    }
  }

  static Future<bool> deleteCategory(String categoryId) async {
    try {
      await _firestore.collection(_categoriesCollection).doc(categoryId).update(
        {'isActive': false, 'updatedAt': FieldValue.serverTimestamp()},
      );
      return true;
    } catch (e) {
      print('Error deleting category: $e');
      return false;
    }
  }

  static Future<bool> categoryExists(String categoryName) async {
    try {
      final querySnapshot = await _firestore
          .collection(_categoriesCollection)
          .where('name', isEqualTo: categoryName)
          .limit(1)
          .get();

      return querySnapshot.docs.isNotEmpty;
    } catch (e) {
      print('Error checking category existence: $e');
      return false;
    }
  }
}
