import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:app_abs/models/menu.dart';

class FavoriteService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  static String get userId {
    final user = _auth.currentUser;
    if (user == null) throw Exception('User not logged in');
    return user.uid;
  }

  static CollectionReference<Map<String, dynamic>> get _userFavoritesRef {
    final user = _auth.currentUser;
    if (user == null) throw Exception('User not logged in');
    return _firestore.collection('favorites').doc(user.uid).collection('userFavorites');
  }

  static Future<void> addToFavorites(Menu menu) async {
    final docRef = _userFavoritesRef.doc(menu.id);
    await docRef.set({
      'menuId': menu.id,
      'name': menu.name,
      'category': menu.category,
      'price': menu.price,
      'primaryImage': menu.primaryImage,
      'images': menu.images,
      'description': menu.description,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> removeFromFavorites(String menuId) async {
    await _userFavoritesRef.doc(menuId).delete();
  }

  static Future<List<Menu>> getFavorites() async {
    final snapshot = await _userFavoritesRef.get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return Menu(
        id: data['menuId'] ?? '',
        name: data['name'] ?? '',
        category: data['category'] ?? '',
        price: (data['price'] ?? 0.0).toDouble(),
        images: List<String>.from(data['images'] ?? []),
        primaryImage: data['primaryImage'] ?? '',
        description: data['description'] ?? '',
        currency: 'Rp',
        stock: 0,
        isActive: true,
        isFeatured: false,
        isOnSale: false,
        rating: 0.0,
        reviewCount: 0,
        tags: const [],
        details: const {},
      );
    }).toList();
  }

  static Future<bool> isFavorite(String menuId) async {
    final doc = await _userFavoritesRef.doc(menuId).get();
    return doc.exists;
  }
}
