import 'package:flutter/material.dart';
import 'package:mis_lab2/models/recipe.dart';
import 'package:mis_lab2/screens/favorites_screen.dart';
import 'package:mis_lab2/services/favourites_service.dart';
import 'package:mis_lab2/services/recipe_service.dart';

class RecipeDetails extends StatefulWidget {
  final String? mealId;

  const RecipeDetails({super.key, this.mealId});

  @override
  State<RecipeDetails> createState() => _RecipeDetailsState();
}

class _RecipeDetailsState extends State<RecipeDetails> {
  Recipe? _recipe;
  String? _errorMessage;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRecipe();
  }

  Future<void> _loadRecipe() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final recipe = widget.mealId != null
          ? await loadRecipeById(widget.mealId!)
          : await loadRandomRecipe();
      if (!mounted) return;
      setState(() {
        _recipe = recipe;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget body;

    if (_isLoading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_errorMessage != null) {

      body = Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_errorMessage!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _loadRecipe,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    } else if (_recipe == null) {
      body = const Center(child: Text('Recipe not found.'));
    } else {
      final recipe = _recipe!;
      body = SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (recipe.imageUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  recipe.imageUrl,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 16),
            Text(recipe.name, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            Text('Ingredients', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            ...recipe.ingredients.map((item) => Text('• $item')),
            const SizedBox(height: 16),
            Text(
              'Instructions',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(recipe.instructions),
            if (recipe.youtubeLink.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('YouTube: ${recipe.youtubeLink}'),
            ],
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.mealId != null ? 'Recipe Details' : 'Random Recipe Details',
        ),
        actions: [
          IconButton(
              tooltip: 'Favorites',
            icon: const Icon(Icons.bookmarks_outlined),
            onPressed: (){
                Navigator.push(context,
                    MaterialPageRoute(
                        builder: (_)=>const FavoritesScreen()));
            },
          ),
          if(_recipe!=null)
            ListenableBuilder(listenable: FavoritesService.instance,
                builder: (context,_) {
                  final recipe=_recipe!;
                  final isFave=FavoritesService.instance.isFavourite(recipe.id);
                  return IconButton(
                    icon: Icon(
                      isFave? Icons.favorite : Icons.favorite_border,
                      color: isFave? Colors.red:null,
                    ),
                    tooltip: isFave? 'Remove from favorites' : 'Add to favorites',
                    onPressed: (){
                      FavoritesService.instance.toggleFavourite(recipe);
                    },
                  );
                }

            )

        ],
      ),

      body: body,
    );
  }
}
