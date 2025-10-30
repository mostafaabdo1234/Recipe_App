import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/cubits/favorite_cubit.dart';
import 'package:recipe_app/models/meals_model.dart';
import 'package:recipe_app/pages/details_page.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key, required this.mealsModel});
  final MealsModel mealsModel;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteCubit, List<MealsModel>>(
      builder: (context, state) {
        final isFav = state.any((fav) => fav.id == mealsModel.id);
        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              DetailsPage.id1,
              arguments: mealsModel.id,
            );
          },
          child: Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(16),
            ),
            elevation: 4,
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.vertical(
                        top: Radius.circular(16),
                      ),
                      child: Image.network(
                        mealsModel.mealImage,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 12,
                      ),
                      child: Text(
                        mealsModel.mealName,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 3,
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 12, bottom: 12),
                      child: Text(
                        mealsModel.category,
                        style: TextStyle(fontSize: 17),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  left: 130,
                  top: 300,
                  child: IconButton(
                    onPressed: () {
                      context.read<FavoriteCubit>().toggleFavorite(mealsModel);
                    },
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      size: 30,
                      color: isFav ? Colors.red : Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
