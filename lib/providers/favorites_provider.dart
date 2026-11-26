import 'package:flutter_riverpod/legacy.dart';
import 'package:meals_app/models/meal.dart';

class FavoriteMealProvider extends StateNotifier<List<Meal>> {
  // super de ilk degeri veriyoruz ve bu ilk deger hicbir sartta yeniden atanamiyor yada degistirelmiyor
  FavoriteMealProvider() : super([]);
  bool toggleMealFavoritesStatus(Meal meal) {
    final mealIsFavorite = state.contains(meal);
    if (mealIsFavorite) {
      state = state.where((x) => x.id != meal.id).toList();
      return false;
    } else {
      state = [...state, meal];
      return true;
    }
  }
}

final favoriteMealsProvider =
    StateNotifierProvider<FavoriteMealProvider, List<Meal>>((ref) {
      return FavoriteMealProvider();
    });
