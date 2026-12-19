

class Category {
  String name;
  String description;
  String  imageUrl;

  Category({required this.name,required this.description, required this.imageUrl});

  factory Category.fromJson(Map<String,dynamic> data){
    return Category(
      name: data['strCategory'] as String,
      description:data['strCategoryDescription'] as String,
      imageUrl: data['strCategoryThumb'] as String

    );
  }


}

