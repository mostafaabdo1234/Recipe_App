import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/cubits/search_cubit/search_cubit.dart';

class CustomTextfield extends StatelessWidget {
  const CustomTextfield({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        onSubmitted: (value) {
          BlocProvider.of<SearchCubit>(context).getmeals(mealName: value);
        },
        cursorColor: Colors.black,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 14),
          fillColor: Colors.white,
          filled: true,
          hintText: 'Search',
          hintStyle: TextStyle(fontSize: 19),
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.black),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.black),
          ),
        ),
      ),
    );
  }
}
