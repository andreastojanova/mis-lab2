class Meal{
  String id;
  String name;
  String from_country;
  String imageUrl;


  Meal({required this.id,required this.name,required this.from_country, required this.imageUrl});

  factory Meal.fromJson(Map<String,dynamic> data){
    return Meal(
      id:data['idMeal'] as String,
        name: data['strMeal'] as String,
        from_country:data['strCountry'] as String,
        imageUrl: data['strMealThumb'] as String
    );
  }
}
