import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/cubits/details_cubit/details_cubit.dart';
import 'package:recipe_app/cubits/details_cubit/details_state.dart';
import 'package:recipe_app/widgets/custom_details_listview.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});
  static String id1 = 'DetailsPage';
  @override
  Widget build(BuildContext context) {
    final id = ModalRoute.of(context)!.settings.arguments as String;
    context.read<DetailsCubit>().getDetails(id: id);
    return BlocBuilder<DetailsCubit, DetailsState>(
      builder: (context, state) {
        if (state is LoadingState) {
          return Center(child: CircularProgressIndicator(color: Colors.white,));
        } else if (state is SuccessState) {
          return CustomDetailsListview(mealsModel: state.mealsModel,);
        } else if (state is FailureState) {
          return Center(child: Text('oops there was an error,try later'));
        } else {
          return Center(child: Text('No meal found for this ID'));
        }
      },
    );
  }
}
