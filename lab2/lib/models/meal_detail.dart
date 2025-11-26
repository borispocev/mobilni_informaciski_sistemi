class MealDetail {
  final String id;
  final String name;
  final String thumb;
  final String instructions;
  final String youtube;
  final List<Map<String, String>> ingredients; // [{ingredient: measure}]


  MealDetail({required this.id, required this.name, required this.thumb, required this.instructions, required this.youtube, required this.ingredients});


  factory MealDetail.fromJson(Map<String, dynamic> json) {
    final List<Map<String, String>> ing = [];
    for (var i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient\$i'];
      final measure = json['strMeasure\$i'];
      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        ing.add({ 'ingredient': ingredient.toString(), 'measure': measure?.toString() ?? '' });
      }
    }


    return MealDetail(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      thumb: json['strMealThumb'] ?? '',
      instructions: json['strInstructions'] ?? '',
      youtube: json['strYoutube'] ?? '',
      ingredients: ing,
    );
  }
}