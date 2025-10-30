import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/cubits/meals_category_cubit/meals_category_cubit.dart';
import 'package:recipe_app/cubits/meals_category_cubit/meals_category_state.dart';
import 'package:recipe_app/widgets/custom_meals_gridview.dart';

class MealsCategoryPage extends StatefulWidget {
  const MealsCategoryPage({super.key});
  static String id2 = 'MealsCategoryPage';

  @override
  State<MealsCategoryPage> createState() => _MealsCategoryPageState();
}

class _MealsCategoryPageState extends State<MealsCategoryPage> {
  @override
  bool _isLoaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isLoaded) {
      final String categoryName =
        ModalRoute.of(context)!.settings.arguments as String;
    BlocProvider.of<MealsCategoryCubit>(
      context,
    ).getAllMealsInCategory(category: categoryName);
      _isLoaded = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Meals Category', style: TextStyle(fontSize: 24)),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, size: 27),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: BlocBuilder<MealsCategoryCubit, MealsCategoryState>(
          builder: (context, state) {
            if (state is LoadingState) {
              return Center(child: CircularProgressIndicator());
            } else if (state is SuccessState) {
              return Column(
                children: [
                  Expanded(
                    child: CustomMealsGridview(
                      mealsList: state.mealsInCategory,
                    ),
                  ),
                ],
              );
            } else if (state is FailureState) {
              return Text('oops there was an error,try later');
            } else {
              return Text('No meals found');
            }
          },
        ),
      ),
    );
  }
}
