import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list11flu/add/add_cubit.dart';
import 'package:todo_list11flu/add/add_state.dart';

class AddPage extends StatefulWidget {
  const AddPage({super.key, required this.title});

  final String title;

  @override
  State<AddPage> createState() {
    print("Add Page createState");
    return _AddPageState();
  }
}

class _AddPageState extends State<AddPage> {
  TextEditingController _textEditingController = TextEditingController();
  late Timer timer;
  bool isSuccess = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("Add Page initState");
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      final date = DateTime.now();
      print("${date.minute} : ${date.second}");
    });
  }

  @override
  Widget build(BuildContext context) {
     print("Add Page build");
  return BlocListener<AddCubit, AddState>(listener:(context, state) {
    if (state.status == .empty) {
      isSuccess = false;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${state.message}"), backgroundColor: Colors.red, duration: Duration(seconds: 2))
      );
    } else if (state.status == .notEnoughSymbols) {
      isSuccess = false;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${state.message}"), backgroundColor:  Colors.red, duration: Duration(seconds: 2))
      );
    } else {
      isSuccess = true;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${state.message}"), backgroundColor:  Colors.green, duration: Duration(seconds: 2))
      );
    }
  },
  child: Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Новая задача"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            TextField(
              controller: _textEditingController,
              decoration: 
              InputDecoration(
                labelText: "Введите название задачи", 
                border: OutlineInputBorder()
                ),
            ),
            SizedBox(height: 30),
            TextButton(onPressed: _onSaveTap, child: Text("Сохранить"))
          ],
        ),
      ),
    ),
  );

    
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    timer.cancel();
    _textEditingController.dispose();
     print("Add Page dispose");
  }

  void _onSaveTap() async {
    context.read<AddCubit>().addTodo(_textEditingController.text);
    if (!isSuccess) {
      await Future.delayed(Duration(seconds: 3));
      Navigator.of(context).pop(_textEditingController.text);
    }
  }
}