class Menu {
  final String name;
  final String category;
  final int price;
  final int? oldPrice;
  final String imageUrl;
  final bool isFavorite;
  final String description;

  const Menu({
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    required this.description,
    this.oldPrice,
    this.isFavorite = false,
  });
}

  final List<Menu> menulist = [
    const Menu(
      name: 'Ayam Bakar Pedas Manis',
      category: 'Chicken',
      price: 13000,
      oldPrice: 10000,
      imageUrl: 'assets/images/ayam_bakar.png',
      description: 'Paduan rasa yang sempurna! Ayam pilihan dibakar dengan bumbu rempah otentik, diolesi  kecap manis dan baluran sambal pedas khas. Harum smoky, manisnya pas, pedasnya nagih!'
    ),
      const Menu(
      name: 'Ayam Goreng Penyet',
      category: 'Chicken',
      price: 13000,
      oldPrice: 10000,
      imageUrl: 'assets/images/ayam_goreng.png',
      description: 'Tekstur Ayam Goreng yang renyah di luar dan juicy di dalam, di-penyet (ditekan) di atas sambal terasi mentah segar yang nendang. Disajikan dengan lalapan. Dijamin puas dan keringatan!'
    ),
      const Menu(
      name: 'Bekakak Bakar',
      category: 'Chicken',
      price: 55000,
      oldPrice: 50000,
      imageUrl: 'assets/images/bakakak.png',
      description: 'Sajian istimewa Ayam Bakar utuh satu ekor yang dimasak perlahan dengan bumbu merah kaya rempah, lalu dibakar hingga matang sempurna. Cocok untuk acara keluarga atau makan bareng squad.'
    ),
    const Menu(
      name: 'Es Jeruk',
      category: 'Drink',
      price: 8000,
      oldPrice: 5000,
      imageUrl: 'assets/images/es_jeruk.png',
      description: 'Perasan Jeruk segar pilihan, disajikan dengan es batu. Rasa manis asam yang menyegarkan dan menghilangkan dahaga seketika.'
    ),
    const Menu(
      name: 'Es Teh',
      category: 'Drink',
      price: 8000,
      oldPrice: 5000,
      imageUrl: 'assets/images/es_teh.png',
      description: 'Teh hitam pilihan diseduh dengan gula yang pas dan es batu. Teman setia paling sempurna untuk menemani pedasnya setiap suapan.'
    ),
    const Menu(
      name: 'Ikan Nila Bakar Manis',
      category: 'Fish',
      price: 16000,
      oldPrice: 13000,
      imageUrl: 'assets/images/nila_bakar.png',
      description: 'Ikan Nila segar dibakar dengan olesan bumbu kecap manis, rempah, dan sedikit asam segar. Dagingnya lembut dan bumbunya meresap sempurna. Rasa klasik yang selalu memanjakan lidah.'
    ),
    const Menu(
      name: 'Ikan Nila Goreng',
      category: 'Fish',
      price: 16000,
      oldPrice: 13000,
      imageUrl: 'assets/images/nila_goreng.png',
      description: 'Ikan Nila segar yang digoreng garing hingga kulitnya kriuk renyah. Disajikan hangat. Nikmat dicocol dengan sambal pedas. Simpel, gurih, dan fresh!'
    ),
    const Menu(
      name: 'Tahu Penyet',
      category: 'Other',
      price: 2000,
      oldPrice: 1500,
      imageUrl: 'assets/images/tahu_penyet.png',
      description: 'Tahu yang digoreng hingga matang dengan bumbu gurih, kemudian di-penyet di atas Sambal Terasi Segar. Tekstur lembut tahu berpadu dengan pedasnya sambal. Lauk sederhana, rasa istimewa!'
    ),
    const Menu(
      name: 'Tempe Goreng',
      category: 'Other',
      price: 2000,
      oldPrice: 1500,
      imageUrl: 'assets/images/tempe_goreng.png',
      description: 'Potongan tempe segar yang dibumbui rempah sederhana, lalu digoreng hingga matang keemasan. Pelengkap wajib untuk segala hidangan penyetan atau bakaran.'
    ),
    const Menu(
      name: 'Terong Penyet',
      category: 'Chicken',
      price: 5000,
      oldPrice: 4000,
      imageUrl: 'assets/images/terong_penyet.png',
      description: 'Potongan terong ungu yang digoreng hingga layu dan empuk, lalu di-penyet bersama Sambal Pedas Manis khas kami. Cita rasa gurih, manis, dan pedas yang meleleh di lidah. Wajib coba bagi pecinta sayuran!'
    ),
  ];