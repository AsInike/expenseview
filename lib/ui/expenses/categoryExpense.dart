import 'package:flutter/material.dart';
import '../../models/expense.dart';

class CategoryExpense extends StatelessWidget {
  const CategoryExpense({
    super.key,
    required this.expenses,
  });

  final List<Expense> expenses;

  Map<Category, double> calculateCategoryTotals() {
    Map<Category, double> categoryTotals = {
      Category.food: 0.0,
      Category.travel: 0.0,
      Category.leisure: 0.0,
      Category.work: 0.0,
    };

    for (var expense in expenses) {
      categoryTotals[expense.category] =
          (categoryTotals[expense.category] ?? 0.0) + expense.amount;
    }
    return categoryTotals;
  }

  IconData _getCategoryIcon(Category category) {
    switch (category) {
      case Category.food:
        return Icons.free_breakfast;
      case Category.travel:
        return Icons.travel_explore;
      case Category.leisure:
        return Icons.holiday_village;
      case Category.work:
        return Icons.work;
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoryTotals = calculateCategoryTotals();

    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      width: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          ...categoryTotals.entries.map((entry) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  '\$${entry.value.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Icon(_getCategoryIcon(entry.key)),
              ],
            ),
          )).toList(),
        ],
      ),
    );
  }
}
