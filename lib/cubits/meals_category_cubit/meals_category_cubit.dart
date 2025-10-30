import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/cubits/meals_category_cubit/meals_category_state.dart';
import 'package:recipe_app/services/meals_service.dart';

class MealsCategoryCubit extends Cubit<MealsCategoryState> {
  MealsCategoryCubit() : super(InitialState());

  Future<void> getAllMealsInCategory({required String category}) async {
    emit(LoadingState());
    try {
      final allMeals = await MealsService().allMealsInCategory(
        category: category,
      );
      emit(SuccessState(mealsInCategory: allMeals));
    } on Exception catch (e) {
      emit(FailureState(errMessage: 'there was an error,try later'));
    }
  }
}
