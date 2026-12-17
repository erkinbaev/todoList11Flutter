import 'package:flutter/material.dart';
import 'package:todo_list11flu/add/add_cubit.dart';
import 'package:todo_list11flu/add/add_page.dart';
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list11flu/home/home_cubit.dart';
import 'package:todo_list11flu/home/home_state.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  //Выделяет память для вашего экрана с состоянием
  @override
  State<MyHomePage> createState() {
    print("Home Page createState");
    return _MyHomePageState();
  }
}

class _MyHomePageState extends State<MyHomePage> {
  // TextEditingController textEditingController = TextEditingController();
  //"Экран создается в памяти и готов к прорисовке"

  bool isEmpty = false;

  @override
  void initState() {
    // TODO: implement initState

    _getTodoList();

    super.initState();
    print("Home Page initState");
    //загружаем данные из сети либо локального устройства
    //запускать таймеры или анимации
    //инициализировать свойства без значений
  }

  //Прорисовка интерфейса с готовыми данными
  // @override
  // Widget build(BuildContext context) {
  //   print("Home Page build");

  //   return Scaffold(
  //     appBar: AppBar(
  //       backgroundColor: Theme.of(context).colorScheme.inversePrimary,
  //       title: Text(widget.title),
  //     ),
  //     body: Center(
  //       child: Column(
  //         mainAxisAlignment: .center,
  //         children: [
  //           Visibility(
  //             visible: isTextVisible,
  //             child: Text('You have pushed the button this many times:')
  //             ),
  //           Text(
  //             '$counter',
  //             style: Theme.of(context).textTheme.headlineMedium,
  //           ),
  //           Container(width: 200, height: 100, color: containerColor)
  //         ],
  //       ),
  //     ),
  //     floatingActionButton: FloatingActionButton(
  //       onPressed: _onAddTap,
  //       tooltip: 'Increment',
  //       child: const Icon(Icons.add),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    print("Home Page build");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state.status == .empty) {
            return Center(
              child: Text(
                "У вас на сегодня нет задач, добавьте первую задачу!",
              ),
            );
          } else if (state.status == .isLoading) {
            return Center(child: CircularProgressIndicator());
          } else {
            return Center(
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.todoList.length,
                      itemBuilder: (context, index) {
                        final item = state.todoList[index];
                        return ListTile(title: Text("$item"));
                      },
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onAddTap,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

  //удаляет экран с памяти
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    //отключаем контроллеры
    //отключаем стримы
    //отключаем таймеры или анимации
    print("Home Page dispose");
  }

  void _onAddTap() async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => AddCubit(),
          child: AddPage(title: ""),
        ),
      ),
    );
    if (result != null) {
      print("Текст со второго экрана: $result");
    }
  }

  void _getTodoList() async {
    await Future.delayed(Duration(seconds: 3));
    context.read<HomeCubit>().getTodoList();
  }
}
