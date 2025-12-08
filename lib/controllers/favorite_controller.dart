import 'package:get/get.dart';
import 'package:app_abs/models/menu.dart';
import 'package:app_abs/services/favorite_service.dart';

class FavoriteController extends GetxController {
  final RxList<Menu> _favoriteMenu = <Menu>[].obs;

  List<Menu> get favoriteMenu => _favoriteMenu.toList();

  Future<void> loadFavorites() async {
    final favorites = await FavoriteService.getFavorites();
    _favoriteMenu.value = favorites;
  }

  Future<void> toggleFavorite(Menu menu) async {
    final isFav = await FavoriteService.isFavorite(menu.id);

    if (isFav) {
      await FavoriteService.removeFromFavorites(menu.id);
      _favoriteMenu.removeWhere((item) => item.id == menu.id);
    } else {
      await FavoriteService.addToFavorites(menu);
      _favoriteMenu.add(menu);
    }

    update();
  }

  Future<bool> isFavorite(String menuId) async {
    return await FavoriteService.isFavorite(menuId);
  }
}
