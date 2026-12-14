import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list11flu/home/home_state.dart';

// class HomeCubit extends Cubit<int> {
//   HomeCubit() : super(0) ;

//   void incrementCounter() {
//     emit(state + 1);
//   }
// }

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeState(counter: 0, color: Colors.red)) ;
  List<Color> _colorList = [Colors.blue, Colors.red, Colors.black, Colors.yellow, Colors.green];


  void incrementCounter() {
    emit(state.copyWith(counter: state.counter + 1));
  }

  void changeColor() {
    emit(state.copyWith(color: _colorList[Random().nextInt(_colorList.length)]));
  }
}
