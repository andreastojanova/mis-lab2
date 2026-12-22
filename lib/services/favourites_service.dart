import 'package:flutter/cupertino.dart';
import 'package:mis_lab2/models/recipe.dart';

class FavoritesService extends ChangeNotifier{
  static final FavoritesService instance = FavoritesService._();
  FavoritesService._();

  final List<Recipe> _favouriteRecipes=[];
  List<Recipe> get favouriteRecipes => List.unmodifiable(_favouriteRecipes);
  bool isFavourite(String id)=>_favouriteRecipes.any((r)=>r.id==id);


  void toggleFavourite(Recipe recipe){
    if(isFavourite(recipe.id)){
      _favouriteRecipes.removeWhere((r)=>r.id==recipe.id);
    }else{
      _favouriteRecipes.add(recipe);
    }
    notifyListeners();
  }

}
