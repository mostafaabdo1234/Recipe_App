import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/cubits/category_cubit/category_cubit.dart';
import 'package:recipe_app/cubits/details_cubit/details_cubit.dart';
import 'package:recipe_app/cubits/favorite_cubit.dart';
import 'package:recipe_app/cubits/meals_category_cubit/meals_category_cubit.dart';
import 'package:recipe_app/cubits/search_cubit/search_cubit.dart';
import 'package:recipe_app/pages/details_page.dart';
import 'package:recipe_app/pages/initial_page.dart';
import 'package:recipe_app/pages/main_page.dart';
import 'package:recipe_app/pages/meals_category_page.dart';

void main() {
  runApp(RecipeApp());
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SearchCubit()),
        BlocProvider(create: (context) => DetailsCubit()),
        BlocProvider(create: (context) => CategoryCubit()),
        BlocProvider(create: (context) => MealsCategoryCubit()),
        BlocProvider(create: (context) => FavoriteCubit()),
      ],
      child: MaterialApp(
        routes: {
          MainPage.id: (context) => MainPage(),
          DetailsPage.id1: (context) => DetailsPage(),
          MealsCategoryPage.id2: (context) => MealsCategoryPage(),
          InitialPage.id3: (context) => InitialPage(),
        },
        debugShowCheckedModeBanner: false,
        initialRoute: InitialPage.id3,
      ),
    );
  }
}
