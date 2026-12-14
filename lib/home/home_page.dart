import 'package:flutter/material.dart';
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

  int counter = 0;

  bool isTextVisible = true;
  Color containerColor = Colors.blue;
  List<Color> _colorList = [
    Colors.blue,
    Colors.red,
    Colors.black,
    Colors.yellow,
    Colors.green,
  ];

  @override
  void initState() {
    // TODO: implement initState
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
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                return Container(
                  width: 300,
                  height: 300,
                  color: state.color,
                  child: Center(
                    child: Text("${state.counter}", style: TextStyle(fontSize: 24)),
                  ),
                );
              },
            ),
            TextButton(onPressed: _onChangeColor, child: Text("Покрасить"))
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onPlusTap,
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

  void _onPlusTap() {
    // setState(() {
    //   counter ++;
    // });

    context.read<HomeCubit>().incrementCounter();
  }

  void _onChangeColor() {
    context.read<HomeCubit>().changeColor();
  }

  void _onAddTap() async {
    // final result = await Navigator.of(context).push(MaterialPageRoute(builder: (_) => AddPage(title: "")));
    // if (result != null) {
    //   print("Текст со второго экрана: $result");
    // }

    setState(() {
      counter += 1;
      isTextVisible = !isTextVisible;
      containerColor = _colorList[Random().nextInt(_colorList.length)];

      //принуждает метод build отработать еще раз
    });
    print(counter);
  }
}
