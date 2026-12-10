import 'dart:async';

import 'package:flutter/material.dart';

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
    return Scaffold(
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

  void _onSaveTap() {
    Navigator.of(context).pop(_textEditingController.text);
  }

}