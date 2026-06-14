import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:get/get.dart';
import '../data/model/model_show_favorites.dart';
import '../data/model/model_id_flat.dart';

class FavoriteController extends GetxController {
  final ApiCall _apiCall = ApiCall(whathappens());

  var favoriteItems = <model_show_favorites>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchFavorites();
  }

  void fetchFavorites() async {
    try {
      isLoading(true);
      var response = await _apiCall.showFavFlat();
      favoriteItems.assignAll(response);
    } catch (e) {
      Get.snackbar("Error", "حدث خطأ أثناء جلب البيانات: $e");
    } finally {
      isLoading(false);
    }
  }

  void toggleFavorite(int flatId) async {
    try {
      bool isInFavorite = favoriteItems.any((item) => item.id == flatId);

      if (isInFavorite) {
        await _apiCall.removeFavorite(flatId);
        favoriteItems.removeWhere((item) => item.id == flatId);
      } else {
        await _apiCall.addFavorite(flatId);

        model_id_flat fullFlat = await _apiCall.showSpecificFlat(flatId);

        favoriteItems.add(model_show_favorites(
          id: fullFlat.id,
          image1: fullFlat.image1,
          city: fullFlat.city,
          area: fullFlat.area,
          pricePerDay: fullFlat.pricePerDay,
          rating: fullFlat.rating,
        ));
      }
    } catch (e) {
      Get.snackbar("Error", "فشل تحديث المفضلة: $e");
    }
  }
}
