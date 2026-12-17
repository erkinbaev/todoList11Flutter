import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list11flu/add/add_state.dart';

class AddCubit extends Cubit<AddState>{
  AddCubit(): super(AddState(status: .empty, message: ""));

  void addTodo(String text) {
    if (text.isEmpty) {
      emit(state.copyWith(status: .empty, message: "Введите название задачи!"));
    } else if (text.length < 3) {
      emit(state.copyWith(status: .notEnoughSymbols, message: "Название слишком короткое!"));
    } else {
      emit(state.copyWith(status: .success, message: "Задача успешно сохранена!"));
    }
  }
}