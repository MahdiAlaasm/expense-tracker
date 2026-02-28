import 'package:new_app/models/expense.dart';
import 'package:flutter/material.dart';

class NewExpenses extends StatefulWidget {
  const NewExpenses({super.key, required this.onAddExpense});

  final void Function(Expense expense) onAddExpense;

  @override
  State<NewExpenses> createState() => _NewExpensesState();
}

class _NewExpensesState extends State<NewExpenses> {
  void submitExpensesDate() {
    final enteredAmunte = double.tryParse(_amountsController.text);
    final invieldAmunte = enteredAmunte == null || enteredAmunte <= 0;

    if (_titleController.text.trim().isEmpty ||
        invieldAmunte ||
        _selectedDate == null) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Invalid Input'),
          content: Text(
            'Please valid the title, amunte, date and category was entered ',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
              },
              child: Text('Okay'),
            ),
          ],
        ),
      );
      return;
    }
    widget.onAddExpense(
      Expense(
        title: _titleController.text,
        amount: enteredAmunte,
        dateTime: _selectedDate!,
        category: _setCategory,
      ),
    );
    Navigator.pop(context);
  }

  final _titleController = TextEditingController();
  final _amountsController = TextEditingController();
  Category _setCategory = Category.food;
  DateTime? _selectedDate;
  void _setAdate() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1, now.month, now.day);

    final pickDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: firstDate,
      lastDate: now,
    );
    setState(() {
      _selectedDate = pickDate;
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(16),
      child: Column(
        children: [
          SizedBox(height: 25),
          TextField(
            controller: _titleController,
            maxLength: 50,
            decoration: InputDecoration(label: Text('Title')),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _amountsController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(label: Text('Amount')),
                ),
              ),
              SizedBox(width: 50),
              Row(
                children: [
                  Text(
                    _selectedDate == null
                        ? 'No slected date'
                        : formatter.format(_selectedDate!),
                  ),
                  IconButton(
                    onPressed: _setAdate,
                    icon: Icon(Icons.calendar_month),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 18),
          Row(
            children: [
              DropdownButton(
                value: _setCategory,
                items: Category.values
                    .map(
                      (category) => DropdownMenuItem(
                        value: category,
                        child: Text(category.name.toUpperCase()),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value == null) {
                    return;
                  }
                  setState(() {
                    _setCategory = value;
                  });
                },
              ),
              Spacer(),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Cancle'),
              ),
              SizedBox(width: 10),
              TextButton(
                onPressed: submitExpensesDate,
                child: Text('Save Expenses'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
