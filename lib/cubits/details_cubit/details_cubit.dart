import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/cubits/details_cubit/details_state.dart';
import 'package:recipe_app/models/meals_model.dart';
import 'package:recipe_app/services/meals_service.dart';

class DetailsCubit extends Cubit<DetailsState> {
  DetailsCubit() : super(InitialState());

  Future<void> getDetails({required String id}) async {
    emit(LoadingState());
    try {
      MealsModel? mealsModel = await MealsService().detailsMeals(id: id);
      if (mealsModel != null) {
        emit(SuccessState(mealsModel: mealsModel));
      } else {
        emit(FailureState(errMessage: 'No meal found for this ID'));
      }
    } on Exception catch (e) {
      emit(FailureState(errMessage: 'there was an error, try later'));
    }
  }
}
