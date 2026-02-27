import 'package:flutter/material.dart';

import 'package:new_app/models/expense.dart';
import 'package:new_app/widgets/expenses_liste/expenses_items.dart';

class ExpensesListe extends StatelessWidget {
  const ExpensesListe({
    super.key,
    required this.expenses,
    required this.onRemoveExpense,
  });

  final Function(Expense) onRemoveExpense;

  final List<Expense> expenses;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length,

      itemBuilder: (ctx, index) => Dismissible(
        key: ValueKey(expenses[index]),
        onDismissed: (direction) {
          onRemoveExpense(expenses[index]);
        },
        child: ExpensesItems(expenses[index]),
      ),
    );
  }
}
