import 'package:flutter/material.dart';
import 'expenses/expenses.dart';
import 'expenses/expenseForm.dart';
import 'expenses/categoryExpense.dart';
import '../models/expense.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final List<Expense> _expenses = List.from(dummyExpenses);
  late Expense _deletedExpense;
  late int _deletedIndex;

  void _addExpense(Expense expense) {
    setState(() {
      _expenses.add(expense);
    });
  }

  void _deleteExpense(String expenseId) {
    final index = _expenses.indexWhere((expense) => expense.id == expenseId);
    if (index != -1) {
      _deletedExpense = _expenses[index];
      _deletedIndex = index;

      setState(() {
        _expenses.removeAt(index);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Expense deleted'),
          duration: const Duration(seconds: 5),
          action: SnackBarAction(
            label: 'UNDO',
            onPressed: _undoDelete,
          ),
        ),
      );
    }
  }

  void _undoDelete() {
    setState(() {
      _expenses.insert(_deletedIndex, _deletedExpense);
    });
  }

  void openAddExpenseOverlay(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: false,
      context: context,
      builder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
                top: 30,
                left: 16,
                right: 16,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Add new Expense',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text('Close',style: TextStyle(color: Colors.red),),
                    ),
                  ),
                ],
              ),
            ),
            
            Expanded(
              child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16),
              width: double.infinity,
              child: ExpenseForm(onAddExpense: _addExpense),
            ),)
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        title: const Text('MyExpense App not Yours'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => openAddExpenseOverlay(context),
          ),
        ],
      ),
      body: Column(
        children: [
          CategoryExpense(expenses: _expenses),
          Expanded(
            child: ExpensesView(expenses: _expenses, onDeleteExpense: _deleteExpense),
          ),
        ],
      )
    );
  }
}
