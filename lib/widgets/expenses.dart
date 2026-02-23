import 'package:flutter/material.dart';
import 'package:new_app/widgets/expenses_liste/expenses_liste.dart';
import 'package:new_app/models/expense.dart';
import 'package:new_app/widgets/new_expenses.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends State<Expenses> {
  void _openAddbutton() {
    showModalBottomSheet(context: context, builder: (ctx) => NewExpenses());
  }

  final List<Expense> _registeredExpenses = [
    Expense(
      title: 'flutter courses',
      amount: 15.50,
      dateTime: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      title: 'cinema',
      amount: 7.99,
      dateTime: DateTime.now(),
      category: Category.lesiure,
    ),
    Expense(
      title: 'pizza',
      amount: 10.99,
      dateTime: DateTime.now(),
      category: Category.food,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed: _openAddbutton, icon: Icon(Icons.add))],
      ),
      body: Column(
        children: [
          Text("Chart"),
          Expanded(child: ExpensesListe(expenses: _registeredExpenses)),
        ],
      ),
    );
  }
}
