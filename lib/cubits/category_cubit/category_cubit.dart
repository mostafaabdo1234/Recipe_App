import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/cubits/category_cubit/category_state.dart';
import 'package:recipe_app/services/meals_service.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit() : super(InitialState());

  Future<void> getAllCategories()async {
    emit(LoadingState());
    try {
      final categoryModel =await MealsService().categoriesMeals();
      emit(SuccessState(categoryModel: categoryModel));
    } on Exception catch (e) {
      emit(FailureState(errMessage: 'oops there was an error, try later'));
    }
  }
}
