class Ingredient {
  final String name;
  final int calories;

  Ingredient({required this.name, required this.calories});
}

final List<Ingredient> ingredients = [
  Ingredient(name: 'Apple', calories: 52),
  Ingredient(name: 'Banana', calories: 89),
  Ingredient(name: 'Chicken Breast', calories: 165),
  Ingredient(name: 'Rice', calories: 130),
  Ingredient(name: 'Broccoli', calories: 55),
];
