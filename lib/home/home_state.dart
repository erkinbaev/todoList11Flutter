
import 'package:flutter/material.dart';

enum TodoStatus {
  success,
  empty, 
  isLoading
}

class HomeState {
   TodoStatus status;
   List<String> todoList;

   HomeState({required this.status, required this.todoList});

  HomeState copyWith({TodoStatus? status, List<String>? todoList}) {
    return HomeState(status: status ?? this.status, todoList: todoList ?? this.todoList);
  }
}