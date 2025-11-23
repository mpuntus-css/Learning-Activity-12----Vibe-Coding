import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myapp/ingredients.dart';

class AddMealPage extends StatefulWidget {
  const AddMealPage({super.key});

  @override
  State<AddMealPage> createState() => _AddMealPageState();
}

class _AddMealPageState extends State<AddMealPage> {
  final List<Ingredient> _selectedIngredients = [];
  int _totalCalories = 0;

  void _addIngredient(Ingredient ingredient) {
    setState(() {
      _selectedIngredients.add(ingredient);
      _totalCalories += ingredient.calories;
    });
  }

  void _removeIngredient(Ingredient ingredient) {
    setState(() {
      _selectedIngredients.remove(ingredient);
      _totalCalories -= ingredient.calories;
    });
  }

  Future<void> _saveMeal() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await FirebaseFirestore.instance.collection('meals').add({
        'userId': user.uid,
        'calories': _totalCalories,
        'timestamp': FieldValue.serverTimestamp(),
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Meal')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: ingredients.length,
              itemBuilder: (context, index) {
                final ingredient = ingredients[index];
                final isSelected = _selectedIngredients.contains(ingredient);
                return ListTile(
                  title: Text(ingredient.name),
                  subtitle: Text('${ingredient.calories} calories'),
                  trailing: isSelected
                      ? IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () => _removeIngredient(ingredient),
                        )
                      : IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () => _addIngredient(ingredient),
                        ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(
                  'Total Calories: $_totalCalories',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _saveMeal,
                  child: const Text('Save Meal'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
