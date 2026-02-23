import 'package:new_app/models/expense.dart';
import 'package:flutter/material.dart';

class NewExpenses extends StatefulWidget {
  const NewExpenses({super.key});

  @override
  State<NewExpenses> createState() => _NewExpensesState();
}

class _NewExpensesState extends State<NewExpenses> {
  final _titleController = TextEditingController();
  final _amountsController = TextEditingController();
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

          Row(
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Cancle'),
              ),
              TextButton(
                onPressed: () {
                  print(_titleController.text);
                  print(_amountsController.text);
                },
                child: Text('Save Expenses'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
