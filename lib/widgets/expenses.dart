import 'package:flutter/material.dart';
import 'package:new_app/widgets/chart/chart_bar.dart';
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
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (ctx) => NewExpenses(onAddExpense: _addExpenses),
    );
  }

  void _addExpenses(Expense expense) {
    setState(() {
      _registeredExpenses.add(expense);
    });
  }

  void _removeExpenses(Expense expense) {
    final expenseIndex = _registeredExpenses.indexOf(expense);
    setState(() {
      _registeredExpenses.remove(expense);
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Expense deleted'),
        duration: Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _registeredExpenses.insert(expenseIndex, expense);
            });
          },
        ),
      ),
    );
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
    Widget mainContent = Center(
      child: Text('Ther is no Expenses, Trey add some expenses!'),
    );

    if (_registeredExpenses.isNotEmpty) {
      mainContent = ExpensesListe(
        expenses: _registeredExpenses,
        onRemoveExpense: _removeExpenses,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Expenses App'),
        actions: [IconButton(onPressed: _openAddbutton, icon: Icon(Icons.add))],
      ),
      body: Column(
        children: [
          Chart(expenses: _registeredExpenses),
          Expanded(child: mainContent),
        ],
      ),
    );
  }
}
