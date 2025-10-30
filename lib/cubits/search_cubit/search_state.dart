import 'package:recipe_app/models/meals_model.dart';

abstract class SearchState {}

class InitialState extends SearchState {}

class LoadingState extends SearchState {}

class SuccesState extends SearchState {
  final List<MealsModel> mealls;

  SuccesState({required this.mealls});
}

class FailureState extends SearchState {
  final String errMessage;

  FailureState({required this.errMessage});
}
