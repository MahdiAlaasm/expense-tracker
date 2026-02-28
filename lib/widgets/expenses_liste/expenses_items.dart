import 'package:flutter/material.dart';
import 'package:new_app/models/expense.dart';

class ExpensesItems extends StatelessWidget {
  const ExpensesItems(this.expenses, {super.key});
  final Expense expenses;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 16, horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  expenses.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Text('\$${expenses.amount.toStringAsFixed(2)}'),
                    Spacer(),
                    Row(
                      children: [
                        Icon(categoryIcons[expenses.category]),
                        SizedBox(width: 10),
                        Text(expenses.formattedDate),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
