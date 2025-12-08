import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreDataSeeder {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static Future<void> seedAllData() async {
    print('Memulai proses seeding data ke Firestore...');
    await seedCategories();
    await seedMenu();
    print('Semua data sample berhasil dimasukkan ke Firestore!');
  }

  static Future<void> seedCategories() async {
    final sampleCategories = [
      {
        'name': 'Ayam',
        'displayName': 'Bakar & Goreng',
        'description': 'Ayam Bakar dan Goreng',
        'isActive': true,
        'order': 1,
        'subcategories': ['Ayam', 'Bakar', 'Goreng'],
        'metadata': {'color': '#F44336', 'icon': 'restaurant'},
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Ikan',
        'displayName': 'Bakar & Goreng',
        'description': 'Ikan Bakar & Goreng',
        'isActive': true,
        'order': 2,
        'subcategories': ['Ikan', 'Bakar', 'Goreng'],
        'metadata': {'color': '#2196F3', 'icon': 'set_meal'},
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Minuman',
        'displayName': 'Panas & Dingin',
        'description': 'Minuman Panas dan Dingin',
        'isActive': true,
        'order': 3,
        'subcategories': ['Minuman', 'Panas', 'Dingin'],
        'metadata': {'color': '#4CAF50', 'icon': 'local_cafe'},
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Pelengkap',
        'displayName': 'Gorengan',
        'description': 'Menu Pelengkap Bakar dan Goreng',
        'isActive': true,
        'order': 4,
        'subcategories': ['Pelengkap', 'Gorengan'],
        'metadata': {'color': '#FFC107', 'icon': 'emoji_food_beverage'},
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
    ];

    try {
      print('Mengecek data kategori...');
      final existingCategories = await _firestore.collection('categories').get();

      if (existingCategories.docs.isEmpty) {
        print('Menambahkan sample categories...');
        for (var category in sampleCategories) {
          await _firestore.collection('categories').add(category);
        }
        print('Categories berhasil dimasukkan!');
      } else {
        print('Categories sudah ada, skip seeding.');
      }
    } catch (e) {
      print('Error seeding categories: $e');
    }
  }

  static Future<void> seedMenu() async {
    final sampleMenuList = [
      {
        'name': 'Ayam Bakar Pedas Manis',
        'description':
            'Paduan rasa yang sempurna! Ayam pilihan dibakar dengan bumbu rempah otentik, diolesi kecap manis dan sambal pedas khas.',
        'category': 'Ayam',
        'subcategory': 'Ayam Bakar',
        'price': 10000,
        'oldPrice': 13000,
        'currency': 'Rp',
        'images': ['https://i.imgur.com/YBppguD.jpg'],
        'primaryImage': 'https://i.imgur.com/YBppguD.jpg',
        'stock': 25,
        'isActive': true,
        'isFeatured': true,
        'isOnSale': true,
        'rating': 4.5,
        'reviewCount': 89,
        'tags': ['popular', 'favorite'],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'searchKeywords': ['ayam', 'bakar', 'pedas', 'manis'],
      },
      {
        'name': 'Ayam Goreng Penyet',
        'description':
            'Ayam Goreng renyah di luar dan juicy di dalam, disajikan dengan sambal terasi mentah segar.',
        'category': 'Ayam',
        'subcategory': 'Ayam Goreng',
        'price': 10000,
        'oldPrice': 13000,
        'currency': 'Rp',
        'images': ['https://i.imgur.com/06EjVyg.jpg'],
        'primaryImage': 'https://i.imgur.com/06EjVyg.jpg',
        'stock': 25,
        'isActive': true,
        'isFeatured': true,
        'isOnSale': true,
        'rating': 4.5,
        'reviewCount': 89,
        'tags': ['popular', 'favorite'],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'searchKeywords': ['ayam', 'goreng', 'penyet', 'pedas'],
      },
      {
        'name': 'Bekakak Bakar',
        'description':
            'Ayam bakar utuh satu ekor dimasak perlahan dengan bumbu merah kaya rempah.',
        'category': 'Ayam',
        'subcategory': 'Ayam Bakar',
        'price': 50000,
        'oldPrice': 55000,
        'currency': 'Rp',
        'images': ['https://i.imgur.com/HTppDem.jpg'],
        'primaryImage': 'https://i.imgur.com/HTppDem.jpg',
        'stock': 25,
        'isActive': true,
        'isFeatured': false,
        'isOnSale': true,
        'rating': 4.7,
        'reviewCount': 102,
        'tags': ['special', 'family'],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'searchKeywords': ['ayam', 'bakar', 'bekakak', 'utuh'],
      },
      {
        'name': 'Es Jeruk',
        'description': 'Perasan jeruk segar dengan es batu, manis asam menyegarkan.',
        'category': 'Minuman',
        'subcategory': 'Es',
        'price': 5000,
        'oldPrice': 8000,
        'currency': 'Rp',
        'images': ['https://i.imgur.com/90A7gor.jpg'],
        'primaryImage': 'https://i.imgur.com/90A7gor.jpg',
        'stock': 50,
        'isActive': true,
        'isFeatured': false,
        'isOnSale': true,
        'rating': 4.4,
        'reviewCount': 70,
        'tags': ['fresh', 'drink'],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'searchKeywords': ['es', 'jeruk', 'minuman', 'dingin'],
      },
      {
        'name': 'Es Teh Manis',
        'description': 'Teh hitam manis dingin, teman setia semua hidangan.',
        'category': 'Minuman',
        'subcategory': 'Es',
        'price': 5000,
        'oldPrice': 8000,
        'currency': 'Rp',
        'images': ['https://i.imgur.com/hrm3CZQ.jpg'],
        'primaryImage': 'https://i.imgur.com/hrm3CZQ.jpg',
        'stock': 50,
        'isActive': true,
        'isFeatured': true,
        'isOnSale': true,
        'rating': 4.6,
        'reviewCount': 80,
        'tags': ['drink', 'favorite'],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'searchKeywords': ['es', 'teh', 'manis', 'minuman'],
      },
      {
        'name': 'Ikan Nila Bakar Manis',
        'description': 'Ikan nila segar dibakar dengan bumbu kecap manis dan rempah.',
        'category': 'Ikan',
        'subcategory': 'Ikan Bakar',
        'price': 13000,
        'oldPrice': 16000,
        'currency': 'Rp',
        'images': ['https://i.imgur.com/jJlRTbX.jpg'],
        'primaryImage': 'https://i.imgur.com/jJlRTbX.jpg',
        'stock': 20,
        'isActive': true,
        'isFeatured': false,
        'isOnSale': true,
        'rating': 4.5,
        'reviewCount': 75,
        'tags': ['ikan', 'bakar'],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'searchKeywords': ['ikan', 'nila', 'bakar', 'manis'],
      },
      {
        'name': 'Ikan Nila Goreng',
        'description': 'Ikan nila goreng garing dan gurih, disajikan hangat.',
        'category': 'Ikan',
        'subcategory': 'Ikan Goreng',
        'price': 13000,
        'oldPrice': 16000,
        'currency': 'Rp',
        'images': ['https://i.imgur.com/dmCvlKS.jpg'],
        'primaryImage': 'https://i.imgur.com/dmCvlKS.jpg',
        'stock': 20,
        'isActive': true,
        'isFeatured': true,
        'isOnSale': true,
        'rating': 4.5,
        'reviewCount': 89,
        'tags': ['popular', 'favorite'],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'searchKeywords': ['ikan', 'nila', 'goreng'],
      },
      {
        'name': 'Tahu Penyet',
        'description':
            'Tahu goreng gurih di-penyet di atas sambal terasi segar khas penyetan.',
        'category': 'Pelengkap',
        'subcategory': 'Gorengan',
        'price': 1500,
        'oldPrice': 2000,
        'currency': 'Rp',
        'images': ['https://i.imgur.com/DSrKABP.jpg'],
        'primaryImage': 'https://i.imgur.com/DSrKABP.jpg',
        'stock': 50,
        'isActive': true,
        'isFeatured': true,
        'isOnSale': true,
        'rating': 4.4,
        'reviewCount': 60,
        'tags': ['pelengkap', 'goreng'],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'searchKeywords': ['tahu', 'penyet', 'gorengan'],
      },
      {
        'name': 'Tempe Goreng',
        'description': 'Tempe bumbu gurih digoreng keemasan, renyah dan lezat.',
        'category': 'Pelengkap',
        'subcategory': 'Gorengan',
        'price': 1500,
        'oldPrice': 2000,
        'currency': 'Rp',
        'images': ['https://i.imgur.com/925s6Ld.jpg'],
        'primaryImage': 'https://i.imgur.com/925s6Ld.jpg',
        'stock': 50,
        'isActive': true,
        'isFeatured': false,
        'isOnSale': true,
        'rating': 4.3,
        'reviewCount': 55,
        'tags': ['tempe', 'goreng'],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'searchKeywords': ['tempe', 'goreng', 'pelengkap'],
      },
      {
        'name': 'Terong Penyet',
        'description': 'Terong ungu digoreng dan di-penyet dengan sambal pedas manis.',
        'category': 'Pelengkap',
        'subcategory': 'Gorengan',
        'price': 4000,
        'oldPrice': 5000,
        'currency': 'Rp',
        'images': ['https://i.imgur.com/vukyHwX.jpg'],
        'primaryImage': 'https://i.imgur.com/vukyHwX.jpg',
        'stock': 40,
        'isActive': true,
        'isFeatured': false,
        'isOnSale': true,
        'rating': 4.4,
        'reviewCount': 68,
        'tags': ['terong', 'penyet'],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'searchKeywords': ['terong', 'penyet', 'gorengan'],
      },
    ];

    try {
      print('Mengecek data menu...');
      final existingMenus = await _firestore.collection('menu').get();

      if (existingMenus.docs.isEmpty) {
        print('Menambahkan ${sampleMenuList.length} menu sample...');
        for (var menu in sampleMenuList) {
          await _firestore.collection('menu').add(menu);
        }
        print('Semua menu berhasil dimasukkan!');
      } else {
        print('Menu sudah ada, skip seeding.');
      }
    } catch (e) {
      print('Error seeding menu: $e');
    }
  }
}
