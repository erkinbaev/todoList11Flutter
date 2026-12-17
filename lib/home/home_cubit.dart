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
  HomeCubit() : super(HomeState(status: .isLoading, todoList: [])) ;
  List<String> _todoList = ["Прочитать книгу", "Купить телефон", "Записаться на курсы"];

 

  void getTodoList() {
    if (_todoList.isEmpty == false) {
      emit(state.copyWith(status: .success, todoList: _todoList));
    } else {
      emit(state.copyWith(status: .empty, todoList: []));
    }
  }
}
