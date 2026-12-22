import 'package:flutter/material.dart';
import 'package:mis_lab2/screens/recipe_details.dart';
import 'package:mis_lab2/services/favourites_service.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesService = FavoritesService.instance;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
      ),
      body: ListenableBuilder(
        listenable: favoritesService,
        builder: (context, _) {
          final favorites = favoritesService.favouriteRecipes;

          if (favorites.isEmpty) {
            return const Center(
              child: Text('No favorite recipes yet.'),
            );
          }

          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final recipe = favorites[index];
              return ListTile(
                leading: recipe.imageUrl.isNotEmpty
                    ? Image.network(
                  recipe.imageUrl,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                )
                    : const Icon(Icons.restaurant),
                title: Text(recipe.name),
                trailing: IconButton(
                  icon: const Icon(Icons.favorite, color: Colors.red),
                  onPressed: () => favoritesService.toggleFavourite(recipe),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RecipeDetails(mealId: recipe.id),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}