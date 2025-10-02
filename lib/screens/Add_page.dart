
import 'package:flutter/material.dart';
import 'package:gaybi/models/expence_model.dart';
import 'package:gaybi/screens/http_servise.dart';
class AddPage extends StatefulWidget {
  Expence ?expense;
    AddPage({super.key});
  @override
  State<AddPage> createState() => _AddPageState();
}
class _AddPageState extends State<AddPage> {
  
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  DateTime _date = DateTime.now();
  String _category = "Food";
  @override
  Widget build(BuildContext context) {
    void saveExpense() async {
    if (_formKey.currentState!.validate()) {
      final expense = Expence(
        id: widget.expense?.id,
        amount: int.parse(_amountController.text),
         category: _category,
        note: _noteController.text,
      );

      if (widget.expense != null) {
        await httprequestexp.updateExpense(expense);
      } else {
        await httprequestexp.addNewExpense(expense);
      }

      Navigator.pop(context, expense);
    }
  }
   Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.expense == null ? "Add Expense" : "Edit Expense"),
        actions: [IconButton(icon: Icon(Icons.check), onPressed: saveExpense)],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: "Amount"),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter amount" : null,
              ),
              SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _category,
                decoration: InputDecoration(labelText: "Category"),
                items: ["Food", "Transport", "Shopping", "Other"]
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (val) => setState(() => _category = val!),
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _noteController,
                decoration: InputDecoration(labelText: "Note"),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Text("Date: ${_date.toString().split(' ')[0]}"),
                  Spacer(),
                  TextButton(onPressed: pickDate, child: Text("Pick Date")),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}