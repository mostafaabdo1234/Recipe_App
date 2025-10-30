import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/cubits/search_cubit/search_state.dart';
import 'package:recipe_app/services/meals_service.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(InitialState());

  Future<void> getmeals({required String mealName}) async {
    emit(LoadingState());
    try {
      final mealsModel = await MealsService().searchMeals(
        mealsName: mealName,
      );
      emit(SuccesState(mealls: mealsModel));
    } on Exception catch (e) {
      emit(FailureState(errMessage: 'there was an error, try again'));
    }
  }
}