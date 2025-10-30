import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/models/meals_model.dart';

class FavoriteCubit extends Cubit<List<MealsModel>> {
  FavoriteCubit() : super([]);

  void toggleFavorite(MealsModel meal) {
    if (state.any((fav) => fav.id == meal.id)) {
      emit(state.where((fav) => fav.id != meal.id).toList());
    } else {
      emit([...state, meal]);
    }
  }
  bool isFavorite(String id) {
    return state.any((fav) => fav.id == id);
  }
}
