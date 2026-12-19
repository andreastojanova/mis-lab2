class Recipe {
  String name;
  String instructions;
  List<String> ingredients;
  String imageUrl;
  String youtubeLink;

  Recipe({
    required this.name,
    required this.instructions,
    required this.ingredients,
    required this.imageUrl,
    required this.youtubeLink,
  });

  factory Recipe.fromJson(Map<String, dynamic> data) {
    final List<String> ingredients = [];
    for (var i = 1; i <= 20; i++) {
      final ingredient = (data['strIngredient$i'] as String?)?.trim() ?? '';
      if (ingredient.isNotEmpty) {
        ingredients.add(ingredient);
      }
    }

    return Recipe(
      name: (data['strMeal'] as String?) ?? '',
      instructions: (data['strInstructions'] as String?) ?? '',
      ingredients: ingredients,
      imageUrl: (data['strMealThumb'] as String?) ?? '',
      youtubeLink: (data['strYoutube'] as String?) ?? '',
    );
  }
}