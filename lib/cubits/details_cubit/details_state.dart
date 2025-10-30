import 'package:recipe_app/models/meals_model.dart';

abstract class DetailsState {}

class InitialState extends DetailsState {}

class LoadingState extends DetailsState {}

class SuccessState extends DetailsState {
  final MealsModel mealsModel;

  SuccessState({required this.mealsModel});
}

class FailureState extends DetailsState {
  final String errMessage;

  FailureState({required this.errMessage});
}
