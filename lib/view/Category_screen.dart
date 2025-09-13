import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/const/colors.dart';
import 'package:kids_app/cubit/profile_cubit.dart';
import 'package:kids_app/cubit/username_cubit.dart';

import 'package:kids_app/model/category_model.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBlue,
      appBar: AppBar(
        title: const Text('Category Details'),
        backgroundColor: darkBlue,
      ),
      body: BlocBuilder<categoryCubit, UserState<CategoryResponse>>(
        builder: (context, state) {
          if (state is UserLoading<CategoryResponse>) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is UserError<CategoryResponse>) {
            return Center(child: Text(state.message));
          }

          if (state is UserLoaded<CategoryResponse>) {
            final categories = state.user.data;

            return Padding(
              padding: const EdgeInsets.all(20),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            category.categoryName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
