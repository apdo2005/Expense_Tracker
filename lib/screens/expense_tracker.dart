import 'dart:math';

import 'package:flutter/material.dart';
import 'package:gaybi/db/database.dart';
import 'package:gaybi/models/expence_model.dart';
import 'package:gaybi/screens/http_servise.dart';
import 'package:gaybi/screens/sign_in.dart';

class HomeScreen1 extends StatefulWidget {
  const HomeScreen1({super.key});
  @override
  _HomeScreen1State createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  //   if (result != null) {
  //     setState(() {
  //       if (index == null) {
  //         expenses.add(result);
  //       } else {
  //         expenses[index] = result;
  //       }
  //     });
  //   }
  // }

  // void _deleteExpense(int index) {
  //   httprequestexp.deleteExpense  (expenses[index].id!.toString() );
  //   setState(() {
  //     expenses.removeAt(index);
  //   });
  // }

  // void _clearAll() {
  //   httprequestexp.clearAll();
  //   setState(() {
  //     expenses.clear();
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: Text("Expense Tracker"),
        actions: [
          IconButton(
            icon: Icon(Icons.delete_forever),
            onPressed: ()async {
              await FirebaseDatabase().clearAll();
            },
            tooltip: "Clear All",
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SignInScreen()),
              );
            },
            icon: Icon(Icons.logout_outlined),
          ),
        ],
      ),
      body: Container(
      
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/money.jpg"),
            fit: BoxFit.cover
          ),
          
        ),
        child : Stack(
          children: [
            StreamBuilder(
        stream: FirebaseDatabase().getExpences(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator();
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No expenses yet',style: TextStyle(fontSize: 20),));
          }
          print(snapshot.data);
          final expences = snapshot.data as List<Expence>;
          return ListView.builder(
            itemCount: snapshot.data?.length,
            itemBuilder: (context, index) {
              final expence = expences[index];
              return Card(
                margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text("\$${expence.amount ?? 0}"),
                  ),
                  title: Text(expence.category ?? "No Category"),
                 // subtitle: Text(
                  //  "${expence.note ?? ''} - ${'${expence.date}'.substring(0, 100)}",
                //  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.blue),
                        onPressed: () {
                          _addOrEditExpense(expense: expence, index: index);
                          FirebaseDatabase().updateExpense( expence);
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed:  () async{
                       await   FirebaseDatabase().deleteExpense(expence.id.toString());
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
     
          ]
        )
      )
      , floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.grey,
        child: Icon(Icons.add),
        onPressed: () => _addOrEditExpense(),
      ),
    );
  }

  void _addOrEditExpense({Expence? expense, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddEditScreen(expense: expense)),
    );
  }
}

class AddEditScreen extends StatefulWidget {
  final Expence? expense;

  const AddEditScreen({super.key, this.expense});

  @override
  _AddEditScreenState createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _amountController;
  late TextEditingController _noteController;
  String _category = "Food";
  DateTime _date = DateTime.now();

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController(
      text: widget.expense?.amount?.toString() ?? "",
    );
    _noteController = TextEditingController(text: widget.expense?.note ?? "");
    _category = widget.expense?.category ?? "Food";
  }

  /// ✅ دالة الحفظ
  void _saveExpense() async {
    if (_formKey.currentState!.validate()) {
      final expense = Expence(
        id: widget.expense?.id,
        amount: int.parse(_amountController.text),
        category: _category,
        date: _date.toIso8601String(),
        note: _noteController.text,
      );

      if (widget.expense != null) {
        await FirebaseDatabase().updateExpense(expense);
      } else {
        await FirebaseDatabase().addExpense(expense); // 👈 إضافة للـ Firestore
      }

      Navigator.pop(context, expense); // يرجع للصفحة اللي قبل
    }
  }

  Future<void> _pickDate() async {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: Text(widget.expense == null ? "Add Expense" : "Edit Expense"),
        actions: [
          IconButton(
            icon: Icon(Icons.check),
            onPressed: _saveExpense, 
          ),
        ],
      ),
      body: Container(
  width: double.infinity,
  height: double.infinity,
  decoration: BoxDecoration(
    image: DecorationImage(
      image: AssetImage('assets/MM.jpg'),
      fit: BoxFit.fill,
    ),
  ),
  child: Stack(
    children: [
      Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView(
            children: [
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Amount",
                  labelStyle: TextStyle(color: Colors.white), // لون الليبل
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white70),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blueAccent, width: 2),
                  ),
                ),
                style: TextStyle(color: Colors.white), // لون النص
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter amount" : null,
              ),
              SizedBox(height: 16),
              DropdownButtonFormField<String>(
                dropdownColor: Colors.black87, // خلفية القائمة
                style: TextStyle(color: Colors.white), // لون العناصر
                decoration: InputDecoration(
                  labelText: "Category",
                  labelStyle: TextStyle(color: Colors.white),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white70),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blueAccent, width: 2),
                  ),
                ),
                items: ["Food", "Transport", "Shopping", "Other"]
                    .map((c) => DropdownMenuItem(
                          value: c,
                          child: Text(c, style: TextStyle(color: Colors.white)),
                        ))
                    .toList(),
                onChanged: (val) => setState(() => _category = val!),
                value: _category,
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _noteController,
                decoration: InputDecoration(
                  labelText: "Note",
                  labelStyle: TextStyle(color: Colors.white),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white70),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blueAccent, width: 2),
                  ),
                ),
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    "Date: ${_date.toString().split(' ')[0]}",
                    style: TextStyle(color: Colors.white), // لون النص
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: _pickDate,
                    child: Text("Pick Date"),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.blueAccent, // لون الزر
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ],
  ),
)

    
    );
  }
}
