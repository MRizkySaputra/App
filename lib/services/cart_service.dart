import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:app_abs/models/menu.dart';

class CartService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  static CollectionReference<Map<String, dynamic>> get _userCartRef {
    final user = _auth.currentUser;
    if (user == null) throw Exception('User not logged in');
    return _firestore.collection('carts').doc(user.uid).collection('userCart');
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> get userCartStream {
    final user = _auth.currentUser;
    if (user == null) throw Exception('User not logged in');
    return _firestore
        .collection('carts')
        .doc(user.uid)
        .collection('userCart')
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  static Future<void> addToCart(Menu menu) async {
    final docRef = _userCartRef.doc(menu.id);
    final doc = await docRef.get();

    if (doc.exists) {
      final currentQty = _safeInt(doc.data()?['quantity']);
      await docRef.update({'quantity': currentQty + 1});
    } else {
      await docRef.set({
        'menuId': menu.id,
        'name': menu.name,
        'category': menu.category,
        'price': menu.price,
        'primaryImage': menu.primaryImage,
        'images': menu.images,
        'description': menu.description,
        'quantity': 1,
        'timestamp': FieldValue.serverTimestamp(),
      });
    }
  }

  static Future<void> addAllToCart(List<Menu> menus) async {
    for (var menu in menus) {
      await addToCart(menu);
    }
  }

  static Future<void> updateQuantity(String menuId, int newQty) async {
    final docRef = _userCartRef.doc(menuId);
    if (newQty <= 0) {
      await docRef.delete();
    } else {
      await docRef.update({'quantity': newQty});
    }
  }

  static Future<void> removeFromCart(String menuId) async {
    await _userCartRef.doc(menuId).delete();
  }

  static Future<List<Map<String, dynamic>>> getCartItems() async {
    final snapshot = await _userCartRef.get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      return {
        'id': data['menuId'],
        'name': data['name'],
        'price': (data['price'] ?? 0.0).toDouble(),
        'quantity': _safeInt(data['quantity']),
        'primaryImage': data['primaryImage'],
      };
    }).toList();
  }

  static Future<double> getCartTotal() async {
    final items = await getCartItems();
    double total = 0.0;
    for (var item in items) {
      total += (item['price'] ?? 0.0) * (item['quantity'] ?? 1);
    }
    return total;
  }

  static Future<bool> isInCart(String menuId) async {
    final doc = await _userCartRef.doc(menuId).get();
    return doc.exists;
  }

  static Future<void> clearCart() async {
    final snapshot = await _userCartRef.get();
    for (var doc in snapshot.docs) {
      await doc.reference.delete();
    }
  }

  static int _safeInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is num) return value.toInt();
    if (value is String) {
      return int.tryParse(value) ?? double.tryParse(value)?.toInt() ?? 0;
    }
    return 0;
  }

  static int safeInt(dynamic value) => _safeInt(value);
}
