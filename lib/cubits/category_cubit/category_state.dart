import 'package:recipe_app/models/category_model.dart';

abstract class CategoryState {}

class InitialState extends CategoryState {}

class LoadingState extends CategoryState {}

class SuccessState extends CategoryState {
  final List<CategoryModel> categoryModel;

  SuccessState({required this.categoryModel});
}

class FailureState extends CategoryState {
  final String errMessage;

  FailureState({required this.errMessage});
}
