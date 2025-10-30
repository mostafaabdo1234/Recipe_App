import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/cubits/favorite_cubit.dart';
import 'package:recipe_app/models/meals_model.dart';
import 'package:recipe_app/pages/main_page.dart';
import 'package:recipe_app/widgets/custom_card.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, MainPage.id);
          },
          icon: Icon(Icons.arrow_back, size: 27),
        ),
        title: Text("My Favorites")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: BlocBuilder<FavoriteCubit, List<MealsModel>>(
          builder: (context, favorites) {
            if (favorites.isEmpty) {
              return Center(
                child: Text(
                  "No favorites yet!",
                  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 21),
                ),
              );
            }
            return GridView.builder(
              itemCount: favorites.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.52,
              ),
              physics: BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return CustomCard(mealsModel: favorites[index]);
              },
            );
          },
        ),
      ),
    );
  }
}
