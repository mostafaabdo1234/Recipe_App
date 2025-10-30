import 'package:recipe_app/models/meals_category_model.dart';

abstract class MealsCategoryState {}

class InitialState extends MealsCategoryState {}

class LoadingState extends MealsCategoryState {}

class SuccessState extends MealsCategoryState {
  final List<MealsCategoryModel> mealsInCategory;

  SuccessState({required this.mealsInCategory});
}

class FailureState extends MealsCategoryState {
  final String errMessage;

  FailureState({required this.errMessage});
}
