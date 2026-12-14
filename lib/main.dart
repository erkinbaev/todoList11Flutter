import 'package:flutter/material.dart';
import 'package:todo_list11flu/home/home_cubit.dart';
import 'package:todo_list11flu/home/home_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: 
      BlocProvider(
        create: (_) => HomeCubit(), 
        child: const MyHomePage(title: 'Flutter Demo Home Page')
        )
    );
  }
}

